import AppKit
import CraftedTextField
import SwiftUI

@MainActor final class SampleModel: ObservableObject {
    @Published var email = ""
    @Published var name = ""
    @Published var code = ""
    @Published var enabled = true
    @Published var style = CraftedStyle.adaptive
    @Published var title = CraftedTitle.automatic
    @Published var motion = CraftedMotion.smooth
    @Published var locale = Locale(identifier: "en")
    var submits = 0
    var focus: [String] = []
    var cues: [CraftedCue] = []
    var changes: [CraftedEvent.Kind] = []
    let form = CraftedFormController()
    let emailControl = CraftedFieldControl()
    let codeControl = CraftedFieldControl()
    let nameControl = CraftedFieldControl()
    var completions = 0
}

struct Sample: View {
    @ObservedObject var model: SampleModel
    var body: some View {
        CraftedForm(control: model.form) {
            CraftedTextField.email(text: $model.email)
                .craftedRequired()
                .craftedControl(model.emailControl)
                .craftedID("email", order: 0)
                .disabled(!model.enabled)
            CraftedTextField.name(text: $model.name).craftedRequired().craftedID("name", order: 1)
                .craftedLimit(8, mode: .hard).craftedControl(model.nameControl)
            CraftedTextField.otp(text: $model.code) { model.completions += 1 }
                .craftedControl(model.codeControl).craftedID("code", order: 2)
            CraftedSubmitButton("Check") { model.submits += 1 }
        }
        .craftedStyle(model.style)
        .craftedTitle(model.title)
        .craftedMotion(model.motion)
        .environment(\.locale, model.locale)
        .craftedOnEvent { event in
            if event.kind == .focus { model.focus.append(event.id) }
            model.changes.append(event.kind)
        }
        .craftedHaptics(.validation)
        .craftedFeedbackSink { model.cues.append($0) }
        .frame(width: 390).padding()
    }
}

@main struct HostCheck {
    static func settle() async throws { try await Task.sleep(for: .milliseconds(50)) }
    static func main() async throws {
        _ = NSApplication.shared
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 450, height: 600), styleMask: [.titled], backing: .buffered,
            defer: false)
        window.isReleasedWhenClosed = false
        defer { window.close() }
        let model = SampleModel()
        let host = NSHostingView(rootView: Sample(model: model))
        window.contentView = host
        host.layoutSubtreeIfNeeded()
        try await settle()
        let report = await model.form.validateReport()
        try await settle()
        print("Ordered issues", report.issues.map(\.id), "focus", model.focus, "cues", model.cues)
        precondition(!report.accepted && report.issues.map(\.id) == ["email", "name"])
        precondition(model.focus.last == "email" && model.cues == [.error])
        model.style = .orbit
        model.locale = Locale(identifier: "ar")
        try await settle()
        precondition(model.focus == ["email"])
        model.enabled = false
        try await settle()
        let remaining = await model.form.validateReport()
        try await settle()
        precondition(remaining.issues.map(\.id) == ["name"] && model.focus.last == "name")
        model.name = "Example"
        model.enabled = true
        model.email = "maya@example.com"
        model.code = "000006"
        try await settle()
        precondition(!model.changes.contains(.edit) && !model.changes.contains(.completion))
        let revision = model.form.revision(for: "email") ?? 0
        precondition(model.form.setError("Server issue", for: "email", revision: revision))
        let blocked = await model.form.submit()
        precondition(!blocked && model.submits == 0)
        model.email = "other@example.com"
        try await settle()
        precondition(!model.form.setError("Stale", for: "email", revision: revision))
        let ok = await model.form.submit()
        precondition(ok && model.submits == 1)
        model.form.resetToInitialValues()
        try await settle()
        precondition(model.name.isEmpty && model.email.isEmpty && model.code.isEmpty)
        model.codeControl.focus()
        try await settle()
        guard let digits = window.firstResponder as? NSTextView else { throw CocoaError(.featureUnsupported) }
        digits.insertText("০১ ২৩-৪৫", replacementRange: digits.selectedRange())
        try await settle()
        precondition(model.code == "012345" && model.completions == 1)
        model.style = .split
        try await settle()
        precondition(model.completions == 1)
        digits.setSelectedRange(NSRange(location: 2, length: 2))
        digits.insertText("৭৮", replacementRange: digits.selectedRange())
        try await settle()
        precondition(model.code == "017845" && model.completions == 2)
        digits.setSelectedRange(NSRange(location: 6, length: 0))
        digits.deleteBackward(nil)
        try await settle()
        precondition(model.code == "01784" && model.completions == 2)
        model.code = ""
        model.email = "maya@example.com"
        model.name = "ABCD"
        try await settle()
        model.nameControl.focus()
        try await settle()
        guard let name = window.firstResponder as? NSTextView else { throw CocoaError(.featureUnsupported) }
        name.setSelectedRange(NSRange(location: 1, length: 2))
        name.insertText("👩🏽‍💻xyz1234", replacementRange: name.selectedRange())
        try await settle()
        let committed = await model.form.submit()
        try await settle()
        precondition(committed && model.submits == 2 && model.name == "A👩🏽‍💻xyz12D")

        // Emulate a text input client composing a long draft before choosing a short result.
        model.name = "Tokyo"
        try await settle()
        name.setSelectedRange(NSRange(location: 5, length: 0))
        name.setMarkedText(
            "とうきょう", selectedRange: NSRange(location: 5, length: 0),
            replacementRange: name.selectedRange())
        try await settle()
        precondition(name.hasMarkedText() && name.string == "Tokyoとうきょう")
        let markedRange = name.markedRange()
        model.style = .splitTrace
        model.title = .shrinkUp
        model.motion = .none
        model.locale = Locale(identifier: "bn")
        try await settle()
        precondition(
            window.firstResponder === name && name.hasMarkedText() && name.markedRange() == markedRange)
        precondition(name.string == "Tokyoとうきょう")
        name.insertText("東京", replacementRange: name.markedRange())
        try await settle()
        precondition(!name.hasMarkedText() && model.name == "Tokyo東京")
        // Styling must not resign or recreate the live field or reset a nonempty selection.
        let selected = NSRange(location: 1, length: 2)
        name.setSelectedRange(selected)
        let events = model.changes.count
        for style in [
            CraftedStyle.slideUp, .shrinkUp, .centerUnderline, .splitUnderline, .trace,
            .splitTrace, .gradientTrace, .cornerTrace, .focusSweep, .searchGlow, .floatingEdge,
        ] {
            model.style = style
            model.title =
                style == .floatingEdge ? .floatingEdge : model.title == .shrinkUp ? .slideUp : .shrinkUp
            model.locale = model.locale.identifier == "ar" ? Locale(identifier: "bn") : Locale(identifier: "ar")
            model.motion = model.motion == .none ? .smooth : .none
            try await settle()
            precondition(window.firstResponder === name && name.selectedRange() == selected)
            precondition(model.name == "Tokyo東京" && model.changes.count == events)
        }
        let settled = await model.nameControl.validate()
        precondition(settled && model.name == "Tokyo東京")
        // A host binding can shrink while the old native selection is still active.
        name.setSelectedRange(NSRange(location: 3, length: 4))
        model.name = ""
        try await settle()
        precondition(window.firstResponder === name && name.string.isEmpty)
        name.insertText("Maya", replacementRange: name.selectedRange())
        try await settle()
        precondition(model.name == "Maya")
        window.contentView = nil
        print("Native host integration passed.")
    }
}
