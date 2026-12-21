import SwiftUI

extension FieldView {
    /// Explicit completion motion uses full native code entry. The legacy wave is still validation-bound.
    var completionRevision: UInt64? {
        guard eligible, history.active, !value.isEmpty else { return nil }
        if let length = kind.code {
            if let choice = config.completionMotion {
                guard choice.animation != .none, value.count == length, !status.blocking,
                    history.completed == history.revision
                else { return nil }
                return history.revision
            }
            return CodeWavePolicy.revision(
                enabled: config.codeWave == true, visibleStatus: status,
                validatedStatus: engine.status, count: value.count, expected: length, revision: history.revision
            )
        }
        if kind.password, config.completionMotion != nil,
            config.completionMotion?.animation != CraftedCompletionAnimation.none,
            passwordCompletionRevision == history.revision, status == .valid
        {
            return passwordCompletionRevision
        }
        return nil
    }

    var resolvedCompletionMotion: CraftedCompletionMotion {
        var result = config.completionMotion ?? .init()
        guard result.animation == .automatic else { return result }
        if kind.code != nil {
            switch config.codeCellStyle ?? .automatic {
            case .rail, .split, .brackets, .doubleLine, .splitTrace: result.animation = .edgesIn
            case .orbit, .capsule, .gradient, .gradientTrace: result.animation = .ripple
            case .trace, .cornerTrace, .frame, .outline: result.animation = .trace
            case .tile, .ticket, .badge: result.animation = .bounce
            case .grouped, .underline, .focusSweep: result.animation = .centerOut
            case .dotted, .dashed, .inset: result.animation = .cascade
            case .square, .connected: result.animation = .reverseWave
            case .minimal, .native: result.animation = .simultaneous
            default: result.animation = automaticShellAnimation
            }
        } else {
            result.animation = automaticShellAnimation
        }
        return result
    }

    private var automaticShellAnimation: CraftedCompletionAnimation {
        switch style {
        case .tile, .badge, .ticket: .bounce
        case .orbit, .capsule, .searchGlow, .soft: .ripple
        case .split, .splitUnderline, .splitTrace, .brackets: .edgesIn
        case .centerUnderline, .focusSweep, .floatingEdge: .centerOut
        case .trace, .cornerTrace, .gradientTrace, .frame: .trace
        case .rail, .square, .terminal: .reverseWave
        case .dotted, .dashed, .inset, .ribbon: .cascade
        case .plain, .monochrome: .simultaneous
        default: .wave
        }
    }
}

/// One revision-triggered ornament, never a new editor and never a credential check.
struct CompletionEffect: ViewModifier {
    let revision: UInt64?
    let settings: CraftedCompletionMotion
    let motion: CraftedMotion
    let color: Color
    let radius: CGFloat
    var index = 0
    var count = 1

    private var delay: Double {
        let position: Double
        switch settings.animation {
        case .reverseWave: position = Double(count - 1 - index)
        case .centerOut: position = floor(abs(Double(index) - Double(count - 1) / 2))
        case .edgesIn: position = Double(min(index, count - 1 - index))
        case .simultaneous, .ripple: position = 0
        default: position = Double(index)
        }
        return max(0, position) * settings.stagger
    }

    func body(content: Content) -> some View {
        content.keyframeAnimator(initialValue: CGFloat(0), trigger: revision) { view, progress in
            let amount: CGFloat =
                revision == nil || settings.animation == .none ? 0 : motion == .none ? 1 : progress
            view.overlay {
                CompletionOrnament(
                    settings: settings, color: color, radius: radius, index: index, count: count,
                    progress: amount
                )
                .allowsHitTesting(false).accessibilityHidden(true)
            }
        } keyframes: { _ in
            MoveKeyframe(CGFloat(0))
            LinearKeyframe(CGFloat(0), duration: delay + 0.001)
            CubicKeyframe(CGFloat(1), duration: settings.duration)
        }
    }

}
private struct CompletionOrnament: View {
    let settings: CraftedCompletionMotion
    let color: Color
    let radius: CGFloat
    let index: Int
    let count: Int
    let progress: CGFloat
    var body: some View {
        let shape = RoundedRectangle(cornerRadius: radius)
        let pulse = sin(progress * .pi)
        switch settings.animation {
        case .none:
            EmptyView()
        case .trace:
            shape.strokeBorder(color.opacity(progress * 0.16), lineWidth: 2)
            shape.trim(from: 0, to: progress).stroke(
                color.opacity(progress * 0.9), style: StrokeStyle(lineWidth: 2, lineCap: .round))
        case .bounce:
            shape.fill(color.opacity(0.13 * progress))
                .overlay { shape.strokeBorder(color.opacity(0.85 * progress), lineWidth: 1.5) }
                .scaleEffect(1 + 0.1 * pulse)
                .offset(y: -4 * pulse)
        case .ripple:
            shape.fill(color.opacity(progress * 0.11))
            shape.strokeBorder(color.opacity(0.75 * pulse), lineWidth: 2)
                .scaleEffect(0.75 + 0.25 * progress)
        case .cascade:
            shape.fill(color.opacity(0.19 * progress))
                .scaleEffect(y: progress, anchor: index.isMultiple(of: 2) ? .bottom : .top)
            shape.strokeBorder(color.opacity(progress * 0.7), lineWidth: 1)
        case .simultaneous:
            shape.fill(color.opacity(progress * 0.16))
                .overlay { shape.strokeBorder(color.opacity(0.8 * progress), lineWidth: 2) }
        default:
            // For a single native password editor, the same treatment becomes a directional fill.
            shape.fill(color.opacity(0.18 * progress))
                .scaleEffect(
                    x: count == 1 ? progress : 1,
                    anchor: settings.animation == .reverseWave
                        ? .trailing
                        : settings.animation == .centerOut || settings.animation == .edgesIn
                            ? .center : .leading)
            shape.strokeBorder(color.opacity(progress * 0.78), lineWidth: 1.5)
        }
    }
}
