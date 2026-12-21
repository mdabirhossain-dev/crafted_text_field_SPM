import SwiftUI

/// Custom transition policy. System Reduce Motion always takes precedence.
public enum CraftedMotion: String, CaseIterable, Sendable {
    /// Turn off custom transitions.
    case none
    /// Use short timed transitions for focus and status.
    case smooth
    /// Use a spring for decorative motion with timed status changes.
    case spring
    /// Compatibility spelling for disabled motion.
    public static let off = Self.none
    /// Read the original off setting as well as the current policy names.
    public init?(rawValue: String) {
        switch rawValue {
        case "off", "none": self = .none
        case "smooth": self = .smooth
        case "spring": self = .spring
        default: return nil
        }
    }
    func animation(reduced: Bool, duration: Double = 0.18, ornament: Bool = false) -> Animation? {
        guard self != .none && !reduced else { return nil }
        if self == .spring && ornament { return .spring(response: 0.32, dampingFraction: 0.84) }
        return .easeOut(duration: duration)
    }
}

/// A single user-initiated feedback request.
public enum CraftedCue: Sendable, Equatable {
    /// Explicit positive feedback.
    case success
    /// An explicit validation gesture failed.
    case error
    /// A full code was entered.
    case completed
    /// The user explicitly cleared content.
    case cleared
    /// The user restored a clear snapshot.
    case undo
    /// The user changed password visibility.
    case reveal
}
/// Opt into explicit outcomes or include discrete editing gestures.
public enum CraftedHaptics: String, CaseIterable, Sendable {
    /// Request no sensory feedback.
    case off
    /// Request one outcome for each explicit validation gesture.
    case validation
    /// Also request clear, undo, reveal and code completion feedback.
    case automatic
    func allows(_ cue: CraftedCue) -> Bool {
        self == .automatic || (self == .validation && (cue == .success || cue == .error))
    }
}

struct Pulse: Equatable {
    var serial: UInt64 = 0
    var cue: CraftedCue?
    private var last: Duration?
    private var consumed: UUID?
    mutating func fire(
        _ cue: CraftedCue, mode: CraftedHaptics, gesture: UUID = UUID(),
        now: Duration = Timing().now()
    ) -> Bool {
        guard mode.allows(cue), consumed != gesture else { return false }
        consumed = gesture
        if let last, cue == self.cue && now - last < .milliseconds(300) { return false }
        last = now
        self.cue = cue
        serial &+= 1
        return true
    }
}

extension View {
    @ViewBuilder func fieldFeedback(_ pulse: Pulse) -> some View {
        if #available(visionOS 26.0, *) {
            sensoryFeedback(trigger: pulse) { old, new -> SensoryFeedback? in
                guard old.serial != new.serial else { return nil }
                switch new.cue {
                case .success: return .success
                case .error: return .error
                case .none: return nil
                default: return .selection
                }
            }
        } else {
            self
        }
    }
}
