import AppKit
import CraftedTextField
import SwiftUI

@MainActor private final class Counter {
    var writes = 0
    var edits = 0
    var value = ""
    let control = CraftedFieldControl()
}

private struct MeasuredRow: View {
    @State var draft = ""
    let counter: Counter
    let index: Int
    var body: some View {
        let binding = Binding<String>(
            get: { draft },
            set: { next in
                draft = next
                counter.value = next
                counter.writes += 1
            })
        CraftedTextField("Entry \(index)", text: binding)
            .craftedID("row\(index)", order: index)
            .craftedLimit(300, mode: .soft)
            .craftedValidation(.onChange)
            .craftedControl(counter.control)
            .craftedOnEvent { event in if event.kind == .edit { counter.edits += 1 } }
    }
}

private struct Fixture: View {
    let counters: [Counter]
    let form: CraftedFormControl
    var body: some View {
        ScrollView {
            CraftedForm(control: form) {
                ForEach(counters.indices, id: \.self) { index in
                    MeasuredRow(counter: counters[index], index: index)
                }
            }.padding()
        }.frame(width: 390, height: 780)
    }
}

@MainActor private final class Probe {
    weak var form: CraftedFormControl?
    weak var control: CraftedFieldControl?
    weak var host: NSView?
}

@main struct Benchmark {
    @MainActor private static func cycle(_ window: NSWindow, measuring: Bool) async throws -> Probe {
        let counters = (0..<(measuring ? 50 : 1)).map { _ in Counter() }
        let form = CraftedFormControl()
        let host = NSHostingView(rootView: Fixture(counters: counters, form: form))
        let probe = Probe()
        probe.form = form
        probe.host = host
        probe.control = counters[0].control
        window.contentView = host
        host.layoutSubtreeIfNeeded()
        try await Task.sleep(for: .milliseconds(measuring ? 160 : 25))
        guard form.revision(for: "row\(counters.count - 1)") != nil else {
            throw CocoaError(.coderInvalidValue)
        }
        if measuring {
            counters[0].control.focus()
            try await Task.sleep(for: .milliseconds(80))
            guard let editor = window.firstResponder as? NSTextView else {
                throw CocoaError(.featureUnsupported)
            }
            var samples: [Double] = []
            let clock = ContinuousClock()
            for _ in 0..<200 {
                let before = clock.now
                editor.insertText("x", replacementRange: editor.selectedRange())
                let duration = before.duration(to: clock.now).components
                samples.append(Double(duration.seconds) * 1000 + Double(duration.attoseconds) / 1e15)
                await Task.yield()
            }
            try await Task.sleep(for: .milliseconds(80))
            let active = counters[0]
            print("writes", active.writes, "edits", active.edits, "count", active.value.count)
            guard active.writes == 200, active.edits == 200, active.value.count == 200 else {
                throw CocoaError(.validationMissingMandatoryProperty)
            }
            let values = samples.sorted()
            print(
                "Milliseconds (native insertion, 50 eager fields, 200 events) median", values[99], "p95",
                values[189], "max", values[199])
        }
        window.makeFirstResponder(nil)
        window.contentView = nil
        try await Task.sleep(for: .milliseconds(25))
        return probe
    }

    static func main() async {
        _ = NSApplication.shared
        let window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 390, height: 780), styleMask: [.titled], backing: .buffered,
            defer: false)
        window.isReleasedWhenClosed = false
        defer { window.close() }
        do {
            let large = try await cycle(window, measuring: true)
            var probes: [Probe] = []
            for _ in 0..<20 { probes.append(try await cycle(window, measuring: false)) }
            try await Task.sleep(for: .milliseconds(250))
            print("50-field form released", large.form == nil)
            print(
                "Retained after 20 mount/removal cycles: forms", probes.filter { $0.form != nil }.count,
                "controls", probes.filter { $0.control != nil }.count, "hosts",
                probes.filter { $0.host != nil }.count)
        } catch {
            print("Benchmark failed", error)
            exit(1)
        }
    }
}
