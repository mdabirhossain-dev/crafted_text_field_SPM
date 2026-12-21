import SwiftUI

extension View {
    /// Select a built-in decoration.
    public func craftedStyle(_ value: CraftedStyle) -> some View {
        transformEnvironment(\.crafted) {
            $0.style = value
            $0.custom = nil
        }
    }
    /// Change palettes, fonts, symbols and strings.
    public func craftedTheme(_ value: CraftedTheme) -> some View {
        transformEnvironment(\.crafted) { $0.theme = value }
    }
    /// Merge only the supplied settings.
    public func craftedConfiguration(_ value: CraftedConfiguration) -> some View {
        transformEnvironment(\.crafted) { $0.merge(value) }
    }
    /// Choose a transition policy.
    public func craftedMotion(_ value: CraftedMotion) -> some View {
        transformEnvironment(\.crafted) { $0.motion = value }
    }
    /// Fill code cells in sequence after a successful check. Local checks only confirm the configured rules.
    public func craftedCodeWave(_ enabled: Bool = true) -> some View {
        transformEnvironment(\.crafted) { $0.codeWave = enabled }
    }
    /// Choose how the clear button looks without changing when it appears.
    public func craftedClearStyle(_ style: CraftedClearStyle) -> some View {
        transformEnvironment(\.crafted) { $0.clearStyle = style }
    }
    /// Animate full code entry, or a successfully validated nonempty password, using independent timing.
    public func craftedCompletionAnimation(
        _ animation: CraftedCompletionAnimation = .automatic,
        duration: Double = 0.28, stagger: Double = 0.045
    ) -> some View {
        transformEnvironment(\.crafted) {
            $0.completionMotion = .init(animation, duration: duration, stagger: stagger)
        }
    }
    /// Native SwiftUI menu, floating suggestion panel, or inline dropdown.
    public func craftedComboDropdown(_ dropdown: CraftedComboDropdown) -> some View {
        transformEnvironment(\.crafted) { $0.comboDropdown = dropdown }
    }
    /// Customize the masked PIN cells; native SecureField fallback preserves system masking.
    public func craftedPINMask(size: CraftedPINMaskSize = .medium, symbol: CraftedPINMaskSymbol = .dot)
        -> some View
    {
        transformEnvironment(\.crafted) {
            $0.pinMaskSize = size
            $0.pinMaskSymbol = symbol
        }
    }
    /// Change the projected OTP/PIN segments without changing the outer field decoration.
    public func craftedCodeCellStyle(_ style: CraftedCodeCellStyle) -> some View {
        transformEnvironment(\.crafted) { $0.codeCellStyle = style }
    }
    /// Customize password reveal and optional requirement guidance.
    public func craftedSecureStyle(_ style: CraftedSecureStyle) -> some View {
        transformEnvironment(\.crafted) { $0.secureStyle = style }
    }
    /// Customize the search controls independently of the field shell.
    public func craftedSearchStyle(_ style: CraftedSearchStyle) -> some View {
        transformEnvironment(\.crafted) { $0.searchStyle = style }
    }
    /// Customize the suggestion presentation.
    public func craftedComboStyle(_ style: CraftedComboStyle) -> some View {
        transformEnvironment(\.crafted) { $0.comboStyle = style }
    }
    /// Customize the native attributed editor's formatting controls.
    public func craftedRichTextStyle(_ style: CraftedRichTextStyle) -> some View {
        transformEnvironment(\.crafted) { $0.richTextStyle = style }
    }
    /// Choose when validation starts.
    public func craftedValidation(_ value: ValidationTrigger) -> some View {
        transformEnvironment(\.crafted) { $0.validation = value }
    }
    /// Choose an opt-in feedback policy.
    public func craftedHaptics(_ value: CraftedHaptics = .automatic) -> some View {
        transformEnvironment(\.crafted) { $0.haptics = value }
    }
    /// Select a size class.
    public func craftedSize(_ value: CraftedSize) -> some View {
        transformEnvironment(\.crafted) { $0.size = value }
    }
    /// Override individual measurements.
    public func craftedMetrics(_ value: CraftedMetrics) -> some View {
        transformEnvironment(\.crafted) { $0.metrics.merge(value) }
    }
    /// Place or visually hide the field caption.
    public func craftedTitle(_ value: CraftedTitle) -> some View {
        transformEnvironment(\.crafted) { $0.title = value }
    }
    /// Replace the preset prompt. Pass nil to hide.
    public func craftedPrompt(_ value: CraftedText?) -> some View {
        transformEnvironment(\.crafted) { $0.prompt = .some(value) }
    }
    /// Set or clear supporting text.
    public func craftedHelper(_ value: CraftedText?) -> some View {
        transformEnvironment(\.crafted) { $0.helper = .some(value) }
    }
    /// Supply an advisory, success or revision-scoped blocking error.
    public func craftedMessage(_ value: CraftedMessage?) -> some View {
        transformEnvironment(\.crafted) { $0.message = .some(value) }
    }
    /// Choose when to expose the clear action.
    public func craftedClear(_ value: CraftedClear) -> some View {
        transformEnvironment(\.crafted) { $0.clear = value }
    }
    /// Suppress component snapshots and protect accessibility metadata.
    public func craftedSensitive(_ value: Bool = true) -> some View {
        transformEnvironment(\.crafted) { $0.sensitive = value }
    }
    /// Display a selectable ordinary value without participating in the form.
    public func craftedReadOnly(_ value: Bool = true) -> some View {
        transformEnvironment(\.crafted) { $0.readOnly = value }
    }
    /// Allow explicit password reveal.
    public func craftedReveal(_ value: Bool = true) -> some View {
        transformEnvironment(\.crafted) { $0.reveal = value }
    }
    /// Attach a manual validation handle. Use one instance per mounted field.
    public func craftedControl(_ value: CraftedFieldControl) -> some View {
        transformEnvironment(\.crafted) { $0.control = value }
    }
    /// Receive value-free interaction events.
    public func craftedOnEvent(_ value: @escaping @MainActor @Sendable (CraftedEvent) -> Void) -> some View {
        transformEnvironment(\.crafted) { $0.events = value }
    }
    /// Replace system feedback for testing or host coordination.
    public func craftedFeedbackSink(_ value: @escaping @MainActor @Sendable (CraftedCue) -> Void) -> some View {
        transformEnvironment(\.crafted) { $0.feedback = value }
    }

    /// Use the v2 appearance preset including its original default motion.
    public func craftedFields(_ appearance: FieldAppearance) -> some View {
        transformEnvironment(\.crafted) { value in
            value.style = appearance.style
            value.theme.light.accent = appearance.accent
            value.theme.dark.accent = appearance.accent
            value.validation = appearance.trigger
            value.metrics.radius = appearance.radius
            value.icons = appearance.icons
            value.clear = appearance.clear ? .whileEditing : .never
            value.undo = appearance.undo
            value.motion = appearance.animate ? appearance.motion : CraftedMotion.none
            value.haptics = appearance.haptics
        }
    }
    /// Install a custom decoration without replacing the editable content.
    public func craftedStyle<S: CraftedFieldStyle>(_ style: S) -> some View {
        transformEnvironment(\.crafted) { config in
            config.custom = Decoration { AnyView(style.makeBody(configuration: $0)) }
        }
    }
    /// Require a nonempty value. The marker can be hidden independently.
    public func craftedRequired(_ required: Bool = true, marker: Bool = true) -> some View {
        transformEnvironment(\.crafted) {
            $0.required = required
            $0.requiredMarker = marker
        }
    }
    /// Customize only the required asterisk color. Nil restores the theme's error color.
    public func craftedRequiredMarkerColor(_ color: Color?) -> some View {
        transformEnvironment(\.crafted) { $0.requiredMarkerColor = color }
    }
    /// Attach additional checks in order or explicitly replace preset format rules.
    public func craftedRules(_ rules: [CraftedRule], replace: Bool = false) -> some View {
        transformEnvironment(\.crafted) {
            if replace {
                $0.rules = []
                $0.replace = true
            }
            $0.rules.append(contentsOf: rules)
        }
    }
    /// Set an editing limit and choose counter visibility.
    public func craftedLimit(_ limit: CraftedLimit, counter: Bool = true) -> some View {
        transformEnvironment(\.crafted) {
            $0.limit = limit
            $0.counter = counter
        }
    }
    /// Enable or disable a short in-memory clear undo for ordinary values.
    public func craftedUndo(_ enabled: Bool, duration: Duration = .seconds(5)) -> some View {
        transformEnvironment(\.crafted) {
            $0.undo = enabled
            $0.undoDuration = duration
        }
    }
    /// Override form identity and traversal order.
    public func craftedID(_ id: String, order: Int? = nil) -> some View {
        transformEnvironment(\.crafted) {
            $0.id = id
            $0.order = order
        }
    }
    /// Mirror validation transitions to a host binding.
    @MainActor public func craftedStatus(_ status: Binding<CraftedStatus>) -> some View {
        let set: @MainActor @Sendable (CraftedStatus) -> Void = { next in
            if status.wrappedValue != next { status.wrappedValue = next }
        }
        return transformEnvironment(\.crafted) { $0.status = set }
    }
    /// Bridge a host focus key to the single native editor.
    @MainActor public func craftedFocused<Key: Hashable & Sendable>(
        _ focus: FocusState<Key?>.Binding, equals key: Key
    ) -> some View {
        let link = FocusLink(
            active: { focus.wrappedValue == key },
            change: { active in
                if active {
                    focus.wrappedValue = key
                } else if focus.wrappedValue == key {
                    focus.wrappedValue = nil
                }
            })
        return transformEnvironment(\.crafted) { $0.focus = link }
    }
    /// Bridge Boolean focus to the editor.
    @MainActor public func craftedFocused(_ focus: FocusState<Bool>.Binding) -> some View {
        let link = FocusLink(active: { focus.wrappedValue }, change: { focus.wrappedValue = $0 })
        return transformEnvironment(\.crafted) { $0.focus = link }
    }
    /// Set the leading slot. Provide an accessible label for custom actions.
    public func craftedLeading<Content: View>(
        @ViewBuilder _ content: @escaping @MainActor @Sendable () -> Content
    ) -> some View {
        transformEnvironment(\.crafted) { $0.leading = Slot { AnyView(content()) } }
    }
    /// Display a text affix or explicitly remove the leading slot.
    public func craftedLeading(_ text: String?) -> some View {
        transformEnvironment(\.crafted) { config in
            if let text {
                config.leading = Slot { AnyView(Text(verbatim: text)) }
            } else {
                config.leading = Slot(make: nil)
            }
        }
    }
    /// Set the trailing slot. Provide an accessible label for custom actions.
    public func craftedTrailing<Content: View>(
        @ViewBuilder _ content: @escaping @MainActor @Sendable () -> Content
    ) -> some View {
        transformEnvironment(\.crafted) { $0.trailing = Slot { AnyView(content()) } }
    }
    /// Display a text affix or explicitly remove the trailing slot.
    public func craftedTrailing(_ text: String?) -> some View {
        transformEnvironment(\.crafted) { config in
            if let text {
                config.trailing = Slot { AnyView(Text(verbatim: text)) }
            } else {
                config.trailing = Slot(make: nil)
            }
        }
    }
}
