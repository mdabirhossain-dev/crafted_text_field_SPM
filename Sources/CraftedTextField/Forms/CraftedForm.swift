import SwiftUI

/// An eager validation and keyboard-traversal scope. Nested scopes are independent.
public struct CraftedForm<Content: View>: View {
    @StateObject private var coordinator: CraftedFormControl
    private let content: Content
    private let spacing: CGFloat
    private let scroll: ((String) -> Void)?
    private var legacyTitle: String?
    private var legacyAction: (@MainActor () async -> Void)?
    @Environment(\.crafted) private var config
    @Environment(\.locale) private var locale
    @Environment(\.scenePhase) private var scene

    /// Supply an optional control for programmatic validation and reset.
    public init(
        control: CraftedFormControl? = nil, spacing: CGFloat = 20, scrollTo: ((String) -> Void)? = nil,
        @ViewBuilder content: () -> Content
    ) {
        _coordinator = StateObject(wrappedValue: control ?? CraftedFormControl())
        self.content = content()
        self.spacing = spacing
        scroll = scrollTo
    }
    /// Convenience initializer from v2. Appends a single submit button.
    public init(
        _ title: String, spacing: CGFloat = 18, @ViewBuilder content: () -> Content,
        onValid: @escaping @MainActor () -> Void
    ) {
        self.init(spacing: spacing, content: content)
        legacyTitle = title
        legacyAction = { onValid() }
    }
    /// The native SwiftUI hierarchy for this component.
    public var body: some View {
        ScrollViewReader { proxy in
            VStack(alignment: .leading, spacing: spacing) {
                content
                if coordinator.hasDuplicateIDs {
                    Label(
                        CraftedText.package("duplicate").resolve(locale),
                        systemImage: "exclamationmark.triangle")
                }
                if let legacyTitle, let legacyAction {
                    CraftedSubmitButton(legacyTitle, action: legacyAction)
                }
            }
            .environment(\.formScope, coordinator)
            .onPreferenceChange(OrderKey.self) { [coordinator] order in
                Task { @MainActor in coordinator.sequence = order }
            }
            .transformPreference(OrderKey.self) { $0 = [] }
            .onAppear { configure(proxy) }
            .onChange(of: locale) { _, _ in configure(proxy) }
            .onChange(of: config.haptics) { _, _ in configure(proxy) }
            .onChange(of: scene) { _, next in if next != .active { coordinator.invalidate() } }
            .onDisappear {
                coordinator.invalidate()
                coordinator.scroll = nil
                coordinator.feedback = nil
                coordinator.announce = nil
            }
            .fieldFeedback(config.feedback == nil ? coordinator.pulse : Pulse())
        }
    }
    private func configure(_ proxy: ScrollViewProxy) {
        coordinator.scroll = scroll ?? { proxy.scrollTo($0, anchor: .center) }
        let mode = config.haptics ?? .off
        let sink = config.feedback
        let language = locale
        let strings = config.theme.strings
        coordinator.feedback = { [weak coordinator] cue in
            guard let coordinator else { return }
            var pulse = coordinator.pulse
            if pulse.fire(cue, mode: mode) {
                if let sink { sink(cue) }
                coordinator.pulse = pulse
            }
        }
        coordinator.announce = { message, count in
            let countText = Strings.errors(count, locale: language).resolve(language, overrides: strings)
            AccessibilityNotification.Announcement(countText + ". " + message).post()
        }
    }
}

/// A form-owned submit action. An application decides what happens on success.
public struct CraftedSubmitButton: View {
    private let label: String
    private let action: @MainActor () async -> Void
    @Environment(\.formScope) private var form
    @State private var id = UUID()
    /// Create a labeled asynchronous action inside a form.
    public init(_ title: String, action: @escaping @MainActor () async -> Void) {
        self.label = title
        self.action = action
    }
    /// The native SwiftUI hierarchy for this component.
    public var body: some View {
        if let form {
            SubmitContent(form: form, label: label, action: action)
                .onAppear {
                    form.action = action
                    form.submitID = id
                }
                .onDisappear {
                    if form.submitID == id {
                        form.action = nil
                        form.submitID = nil
                    }
                }
        } else {
            Button(label) {}.disabled(true)
        }
    }
}

private struct SubmitContent: View {
    @ObservedObject var form: CraftedFormControl
    let label: String
    let action: @MainActor () async -> Void
    var body: some View {
        Button {
            Task { await form.perform(action) }
        } label: {
            HStack {
                if form.isSubmitting { ProgressView() }
                Text(verbatim: label).fontWeight(.semibold)
            }.frame(maxWidth: .infinity, minHeight: 36)
        }
        .buttonStyle(.borderedProminent)
        .disabled(form.isSubmitting || form.hasDuplicateIDs)
    }
}
