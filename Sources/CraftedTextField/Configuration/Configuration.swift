import SwiftUI

/// Choose when the first validation is requested.
public enum ValidationTrigger: String, CaseIterable, Sendable {
    /// Validate accepted edits and debounce remote checks.
    case onChange
    /// Validate touched content when editing ends.
    case onBlur
    /// Wait for a submit gesture and then recheck corrections.
    case onSubmit
    /// Run only on an explicit validation request or form submission.
    case manual
}
/// Placement of the visible, accessible caption.
public enum CraftedTitle: String, CaseIterable, Sendable {
    /// Let the decoration choose its caption layout.
    case automatic
    /// Stack a caption before the shell.
    case above
    /// Raise the caption when focused or nonempty.
    case floating
    /// Raise the placeholder at its original size while the value is nonempty.
    case slideUp
    /// Raise and shrink the placeholder while the value is nonempty.
    case shrinkUp
    /// Share a row with the editor when space permits.
    case inline
    /// Hide the caption visually while retaining its accessible name.
    case hidden
    /// Start inside the editor and shrink onto the top border on focus or content.
    case floatingEdge
}
/// Shows the clear affordance only for nonempty editable fields.
public enum CraftedClear: String, CaseIterable, Sendable {
    /// Hide the clear action.
    case never
    /// Offer clear during editing.
    case whileEditing
    /// Offer clear whenever the draft is nonempty.
    case always
}
/// Independent clear affordance. Automatic follows the current shell's design language.
public enum CraftedClearStyle: String, CaseIterable, Sendable {
    case automatic, plain, circle, filled, tile, orbit, capsule, outline, text, soft
}
/// Independent completion motion. Automatic selects a treatment from the visual style.
public enum CraftedCompletionAnimation: String, CaseIterable, Sendable {
    case automatic, none, wave, reverseWave, centerOut, edgesIn, simultaneous, bounce, ripple, trace, cascade
}
public struct CraftedCompletionMotion: Sendable, Equatable {
    public var animation: CraftedCompletionAnimation
    public var duration: Double
    public var stagger: Double
    public init(
        _ animation: CraftedCompletionAnimation = .automatic, duration: Double = 0.28, stagger: Double = 0.045
    ) {
        self.animation = animation
        self.duration = duration.isFinite ? min(1.2, max(0.08, duration)) : 0.28
        self.stagger = stagger.isFinite ? min(0.15, max(0, stagger)) : 0.045
    }
}
/// Select a native menu, a styled anchored panel, or the existing inline suggestions.
public enum CraftedComboDropdown: String, CaseIterable, Sendable {
    case automatic, menu, floating, inline
}
/// Size of a projected masked PIN character. Native SecureField fallbacks use system masking.
public enum CraftedPINMaskSize: String, CaseIterable, Sendable {
    case small, medium, large
    var diameter: CGFloat {
        switch self {
        case .small: 8
        case .medium: 12
        case .large: 17
        }
    }
}
/// Display the masked PIN as a real circular dot or an asterisk.
public enum CraftedPINMaskSymbol: String, CaseIterable, Sendable {
    case dot, asterisk
}
/// Visual treatment of the projected OTP/PIN cells. The native code input stays mounted.
public enum CraftedCodeCellStyle: String, CaseIterable, Sendable {
    /// The original tonal rounded cells.
    case automatic
    case outline, underline, capsule, square, connected, minimal
    case tile, orbit, rail, split, ticket, brackets, frame, dashed, dotted, gradient
    case doubleLine, trace, splitTrace, gradientTrace, cornerTrace, grouped, badge, focusSweep, inset
    /// Show the single native input instead of projecting segments.
    case native
}
/// Password-specific reveal layout and optional requirement feedback. Never applies to masked PINs.
public enum CraftedSecureStyle: String, CaseIterable, Sendable {
    case automatic, tile, orbit, capsule, outline, shield, inline, split, concealed, meter, checklist
    var allowsReveal: Bool { self != .concealed }
}

/// Submit/cancel presentation of a dedicated search bar. Independent of its CraftedStyle shell.
public enum CraftedSearchStyle: String, CaseIterable, Sendable {
    case automatic, minimal, tile, orbit, capsule, outline, inline, split, banner, expandable, cancel
}

/// Presentation of the suggestion results below a combo box.
public enum CraftedComboStyle: String, CaseIterable, Sendable {
    case automatic, tile, capsule, outline, rail, minimal, split, stacked
}

/// Arrangement and visual treatment of native rich-text formatting controls.
public enum CraftedRichTextStyle: String, CaseIterable, Sendable {
    case automatic, tile, capsule, outline, banner, split, stacked, minimal
}
/// A hard cap limits replacements. Soft limits retain invalid drafts.
public enum CraftedLimit: Sendable, Equatable {
    /// Keep the whole draft and report an excess at validation.
    case soft(Int)
    /// Restrict the inserted part of a replacement at commit when safe.
    case hard(Int)
    /// Do not impose a character count.
    case unlimited
    var count: Int? {
        switch self {
        case .soft(let n), .hard(let n): n
        case .unlimited: nil
        }
    }
}
/// Supporting feedback. External errors expire on an accepted edit.
public enum CraftedMessage: Sendable, Equatable {
    /// Explicit positive feedback.
    case success(CraftedText)
    /// Show a nonblocking host message.
    case advisory(CraftedText)
    /// Report a blocking issue.
    case error(CraftedText)
}
/// Reusable sparse settings. Unspecified properties inherit.
public struct CraftedConfiguration: Sendable {
    /// Built-in shell design.
    public var style: CraftedStyle?
    /// Minimum dimensions and spacing scale.
    public var size: CraftedSize?
    /// Custom transition policy, subject to system accessibility preferences.
    public var motion: CraftedMotion?
    /// Feedback requests for supported devices.
    public var haptics: CraftedHaptics?
    /// Timing of the first ordinary validation.
    public var validation: ValidationTrigger?
    /// Require a nonempty value before running format checks.
    public var required: Bool?
    /// Visibility policy for the clear action.
    public var clear: CraftedClear?
    /// Keep a short-lived snapshot of ordinary cleared content.
    public var undo: Bool?
    /// Lifetime of a clear snapshot, capped at five seconds.
    public var undoDuration: Duration?
    /// Present content without allowing edits or participating in submission.
    public var readOnly: Bool?
    /// Disable component history and protect accessibility output.
    public var sensitive: Bool?
    /// Allow a password visibility control.
    public var reveal: Bool?
    /// Character count policy for accepted content.
    public var limit: CraftedLimit?
    /// Show the current count alongside a limit.
    public var counter: Bool?
    /// Placement of the visible caption.
    public var title: CraftedTitle?
    /// Overrides for individual dimensions and colors.
    public var metrics = CraftedMetrics()
    /// Keep a line of space for validation feedback.
    public var reserveMessage: Bool?
    /// Add a visible asterisk when a value is required.
    public var requiredMarker: Bool?
    /// Optional override of the theme's error color for the required asterisk.
    public var requiredMarkerColor: Color?
    public var pinMaskSize: CraftedPINMaskSize?
    public var pinMaskSymbol: CraftedPINMaskSymbol?
    /// Include preset symbols where space permits.
    public var icons: Bool?
    /// Stagger the success tint of visible OTP and PIN cells after validation.
    public var codeWave: Bool?
    public var clearStyle: CraftedClearStyle?
    public var completionMotion: CraftedCompletionMotion?
    public var comboDropdown: CraftedComboDropdown?
    /// Independent cell treatment for OTP and PIN.
    public var codeCellStyle: CraftedCodeCellStyle?
    /// Independent password, search, suggestion and rich editor treatments.
    public var secureStyle: CraftedSecureStyle?
    public var searchStyle: CraftedSearchStyle?
    public var comboStyle: CraftedComboStyle?
    public var richTextStyle: CraftedRichTextStyle?
    var helper: CraftedText??
    var prompt: CraftedText??
    var message: CraftedMessage??
    var rules: [CraftedRule] = []
    var replace = false
    var id: String?
    var order: Int?
    var theme = CraftedTheme()
    var leading: Slot?
    var trailing: Slot?
    // Internal compound input action stays on the outer edge, even for a narrow shell.
    var terminal: Slot?
    var custom: Decoration?
    var events: (@MainActor @Sendable (CraftedEvent) -> Void)?
    var feedback: (@MainActor @Sendable (CraftedCue) -> Void)?
    var status: (@MainActor @Sendable (CraftedStatus) -> Void)?
    var focus: FocusLink?
    var control: CraftedFieldControl?

    /// Construct sparse values. Omitted settings inherit from the parent.
    public init(
        style: CraftedStyle? = nil, size: CraftedSize? = nil,
        validation: ValidationTrigger? = nil, motion: CraftedMotion? = nil,
        haptics: CraftedHaptics? = nil, required: Bool? = nil, clear: CraftedClear? = nil, undo: Bool? = nil
    ) {
        self.style = style
        self.size = size
        self.validation = validation
        self.motion = motion
        self.haptics = haptics
        self.required = required
        self.clear = clear
        self.undo = undo
    }
    mutating func merge(_ next: Self) {
        if next.style != nil { custom = nil }
        style = next.style ?? style
        size = next.size ?? size
        motion = next.motion ?? motion
        haptics = next.haptics ?? haptics
        validation = next.validation ?? validation
        required = next.required ?? required
        clear = next.clear ?? clear
        undo = next.undo ?? undo
        undoDuration = next.undoDuration ?? undoDuration
        readOnly = next.readOnly ?? readOnly
        sensitive = next.sensitive ?? sensitive
        reveal = next.reveal ?? reveal
        limit = next.limit ?? limit
        counter = next.counter ?? counter
        title = next.title ?? title
        reserveMessage = next.reserveMessage ?? reserveMessage
        requiredMarker = next.requiredMarker ?? requiredMarker
        requiredMarkerColor = next.requiredMarkerColor ?? requiredMarkerColor
        pinMaskSize = next.pinMaskSize ?? pinMaskSize
        pinMaskSymbol = next.pinMaskSymbol ?? pinMaskSymbol
        icons = next.icons ?? icons
        codeWave = next.codeWave ?? codeWave
        clearStyle = next.clearStyle ?? clearStyle
        completionMotion = next.completionMotion ?? completionMotion
        comboDropdown = next.comboDropdown ?? comboDropdown
        codeCellStyle = next.codeCellStyle ?? codeCellStyle
        secureStyle = next.secureStyle ?? secureStyle
        searchStyle = next.searchStyle ?? searchStyle
        comboStyle = next.comboStyle ?? comboStyle
        richTextStyle = next.richTextStyle ?? richTextStyle
        metrics.merge(next.metrics)
    }
}

private enum ConfigurationKey: EnvironmentKey {
    static let defaultValue = CraftedConfiguration()
}
extension EnvironmentValues {
    var crafted: CraftedConfiguration {
        get { self[ConfigurationKey.self] }
        set { self[ConfigurationKey.self] = newValue }
    }
}

/// Metadata-only field transition. The payload never carries draft text.
public struct CraftedEvent: Sendable, Equatable {
    /// The transition that occurred without the edited text.
    public enum Kind: Sendable {
        /// The user accepted a different value.
        case edit
        /// The native editor received focus.
        case focus
        /// The native editor lost focus.
        case blur
        /// The user cleared the field.
        case clear
        /// The user restored an ordinary draft.
        case undo
        /// Password visibility changed.
        case reveal
        /// A new code revision reached the full digit count.
        case completion
        /// All applicable checks succeeded.
        case valid
        /// A blocking failure was detected.
        case invalid
        /// A remote check is still running after the display delay.
        case checking
        /// Validation state was reset.
        case reset
    }
    /// Stable identifier for routing this result.
    public let id: String
    /// Transition reported by this event.
    public let kind: Kind
    /// Input or policy generation associated with this result.
    public let revision: UInt64
}

struct Slot: Sendable {
    let make: (@MainActor @Sendable () -> AnyView)?
}
struct FocusLink: Sendable {
    let active: @MainActor @Sendable () -> Bool
    let change: @MainActor @Sendable (Bool) -> Void
}

/// Manual validation and focus access to a single mounted field.
@MainActor public final class CraftedFieldControl {
    var token: UUID?
    var run: (() async -> Bool)?
    var reset: (() -> Void)?
    var request: (() -> Void)?
    /// Create a handle for one field.
    public init() {}
    /// Validate immediately and await the current checks.
    @discardableResult public func validate() async -> Bool { await run?() ?? false }
    /// Cancel work and clear feedback while preserving the draft.
    public func resetValidation() { reset?() }
    /// Request keyboard focus on the mounted editor.
    public func focus() { request?() }
}
