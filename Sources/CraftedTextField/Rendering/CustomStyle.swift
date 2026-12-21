import SwiftUI

/// Decorates one opaque content row. Preserve the live editor and all actions.
@MainActor public protocol CraftedFieldStyle: Sendable {
    /// Context containing the original editor row and semantic style inputs.
    typealias Configuration = CraftedStyleConfiguration
    /// The concrete view returned by a custom decoration.
    associatedtype Body: View
    /// Decorate the provided content exactly once without creating a new editor.
    @ViewBuilder func makeBody(configuration: CraftedStyleConfiguration) -> Body
}

/// Value-free metadata for decoration. The three slots describe occupied regions.
@MainActor public struct CraftedStyleConfiguration {
    /// The only live editor row. Do not cache, duplicate or introspect it.
    public var content: AnyView = AnyView(EmptyView())
    /// Whether the native editor has keyboard focus.
    public var isFocused: Bool { focused }
    /// Semantic stroke color accounting for focus and validity.
    public var resolvedEdge: Color { focused || phase != .neutral ? tint : palette.edge }
    /// The dominant semantic appearance, independent of keyboard focus.
    public enum Phase: Sendable {
        /// No current validation feedback.
        case neutral
        /// A remote check is still running after the display delay.
        case checking
        /// All applicable checks succeeded.
        case valid
        /// Advisory feedback that permits submission.
        case warning
        /// A blocking failure was detected.
        case invalid
        /// The host has disabled interaction.
        case disabled
        /// Present content without allowing edits or participating in submission.
        case readOnly
    }
    /// Position of an occupied region in the row.
    public enum Slot: Sendable, Hashable {
        /// Symbol, prefix or custom leading view.
        case leading
        /// The single native editing region.
        case editor
        /// Action, indicator or custom trailing view.
        case trailing
    }
    /// Dominant appearance after applying disabled and privacy rules.
    public let phase: Phase
    /// Whether the actual editor is focused.
    public let focused: Bool
    /// Minimum dimensions and spacing scale.
    public let size: CraftedSize
    /// Ambient layout direction for directional decoration.
    public let direction: LayoutDirection
    /// Omit displacement, scale changes and animated line travel.
    public let reducedMotion: Bool
    /// Use opaque surfaces instead of materials.
    public let reducedTransparency: Bool
    /// Strengthen essential outlines and foreground contrast.
    public let increasedContrast: Bool
    /// Accessibility text sizes are active.
    public let largeText: Bool
    /// Regions included in the content row.
    public let slots: Set<Slot>
    /// Semantic color for focus, validity and actions.
    public let tint: Color
    /// Active appearance tokens.
    public let palette: CraftedPalette
}
struct Decoration: Sendable {
    var render: @MainActor @Sendable (CraftedStyleConfiguration) -> AnyView
}
