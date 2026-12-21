import SwiftUI

/// Source-compatible settings from the original sample.
public struct FieldAppearance: Sendable {
    /// Built-in shell design.
    public var style: CraftedStyle
    /// Action, caret and focus color.
    public var accent: Color
    /// Original sample validation timing.
    public var trigger: ValidationTrigger
    /// Corner radius in points.
    public var radius: CGFloat
    /// Include preset symbols where space permits.
    public var icons: Bool
    /// Visibility policy for the clear action.
    public var clear: Bool
    /// Keep a short-lived snapshot of ordinary cleared content.
    public var undo: Bool
    /// Enable custom transitions unless accessibility settings prevent them.
    public var animate: Bool
    /// Custom transition policy, subject to system accessibility preferences.
    public var motion: CraftedMotion
    /// Feedback requests for supported devices.
    public var haptics: CraftedHaptics

    /// Create a v2 appearance value with compatibility defaults.
    public init(
        style: CraftedStyle = .adaptive, accent: Color = .indigo,
        trigger: ValidationTrigger = .onBlur, radius: CGFloat = 14,
        icons: Bool = true, clear: Bool = true, animate: Bool = true, undo: Bool = true,
        motion: CraftedMotion = .spring, haptics: CraftedHaptics = .off
    ) {
        self.style = style
        self.accent = accent
        self.trigger = trigger
        self.radius = max(0, radius)
        self.icons = icons
        self.clear = clear
        self.undo = undo
        self.animate = animate
        self.motion = motion
        self.haptics = haptics
    }

    func animation(reduced: Bool) -> Animation? {
        motion.animation(reduced: !animate || reduced)
    }
}
