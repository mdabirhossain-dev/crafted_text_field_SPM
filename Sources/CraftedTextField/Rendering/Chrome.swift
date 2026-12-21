import SwiftUI

/// The editor and gestures live outside this noninteractive rendering layer.
struct Chrome: View {
    let appearance: ResolvedAppearance
    let options: CraftedStyleConfiguration
    let motion: CraftedMotion
    private var defaults: StyleDefaults { appearance.defaults }
    private var metrics: CraftedMetrics { appearance.metrics }
    private var icon: Bool { appearance.icon }

    private var focus: Bool { options.focused && !protected }
    private var palette: CraftedPalette { options.palette }
    private var tint: Color { options.tint }
    private var rtl: Bool { options.direction == .rightToLeft }
    private var protected: Bool { options.phase == .readOnly || options.phase == .disabled }
    private var status: Bool { options.phase != .neutral && !protected }
    private var active: Bool { focus || status }
    private var line: Color {
        if active || defaults.ink { return tint }
        return options.increasedContrast ? palette.ink : palette.edge
    }
    private var width: CGFloat {
        let base = max(0.5, metrics.stroke ?? 1)
        let emphasis: CGFloat = focus || options.phase == .invalid ? 2 : status ? 1.5 : 1
        return base * emphasis + (options.increasedContrast ? 1 : 0)
    }
    var radius: CGFloat { appearance.radius }
    private var shape: RoundedRectangle {
        RoundedRectangle(
            cornerRadius: radius, style: radius > 100 || defaults.traceRoute != nil ? .circular : .continuous)
    }
    private var fill: Color {
        if protected { return palette.well }
        if let custom = metrics.fill { return custom }
        switch defaults.surface {
        case .transparent: return .clear
        case .well: return palette.well
        case .recessed: return focus ? palette.surface : palette.well
        default: return palette.surface
        }
    }
    var captionBackdrop: Color {
        if !protected && defaults.surface == .transparent && metrics.fill == nil { return palette.canvas }
        return fill
    }

    var body: some View {
        ZStack {
            surface
            details
            edge
            if focus && defaults.halo {
                shape.inset(by: -1.5).stroke(
                    tint.opacity(options.increasedContrast ? 0.45 : 0.12), lineWidth: 3)
            }
        }
        .animation(motion.animation(reduced: false), value: focus)
        .animation(motion.animation(reduced: false), value: options.phase)
        .allowsHitTesting(false).accessibilityHidden(true)
    }
    @ViewBuilder private var surface: some View {
        let elevated = defaults.surface == .elevated
        let shadow = metrics.shadow ?? (elevated ? (focus ? 16.0 : 9.0) : 0)
        if defaults.surface == .offset {
            let shift: CGFloat = focus ? 1 : 3
            shape.fill(line).offset(x: rtl ? -shift : shift, y: shift)
        }
        if defaults.surface == .material && !options.reducedTransparency && !protected && metrics.fill == nil {
            shape.fill(.thinMaterial).overlay(shape.fill(palette.surface.opacity(0.76)))
        } else {
            shape.fill(fill).shadow(
                color: .black.opacity(shadow > 0 ? 0.16 : 0), radius: max(0, shadow),
                y: elevated && focus ? 4 : 2)
        }
        if defaults.surface == .soft {
            shape.fill(tint.opacity(0.06)).shadow(color: tint.opacity(focus ? 0.23 : 0.12), radius: 12, y: 4)
        } else if defaults.surface == .spotlight {
            shape.fill(
                RadialGradient(
                    colors: [tint.opacity(0.2), .clear], center: UnitPoint(x: rtl ? 0.9 : 0.1, y: 0.5),
                    startRadius: 0, endRadius: 112))
        } else if defaults.surface == .recessed {
            shape.fill(
                LinearGradient(
                    colors: [.black.opacity(focus ? 0.04 : 0.14), .clear],
                    startPoint: .topLeading, endPoint: UnitPoint(x: 0.06, y: 0.25)))
        }
    }
    @ViewBuilder private var details: some View {
        switch defaults.accent {
        case .rail:
            let border = max(0.5, metrics.stroke ?? 1) * 2 + (options.increasedContrast ? 1 : 0)
            RailAccent(radius: radius, border: border, rtl: rtl, progress: focus ? 1 : 0)
                .fill(tint)
                .clipShape(shape.inset(by: border))
                .environment(\.layoutDirection, .leftToRight)
                .animation(motion.animation(reduced: false, duration: 0.2), value: focus)
        case .divided, .perforated:
            if icon {
                HStack(spacing: 0) {
                    ZStack(alignment: .trailing) {
                        if defaults.accent == .divided {
                            palette.well.overlay(tint.opacity(focus ? 0.15 : 0))
                        } else {
                            Color.clear
                        }
                        VerticalRule().stroke(
                            line,
                            style: StrokeStyle(
                                lineWidth: defaults.accent == .perforated ? 2 : 1,
                                dash: defaults.accent == .perforated ? [3, 3] : [])
                        )
                        .frame(width: 1)
                    }.frame(width: 48)
                    Spacer(minLength: 0)
                }.clipShape(shape)
            }
        case .sweep:
            Rectangle().fill(tint.opacity(0.13))
                .scaleEffect(x: focus ? 1 : 0, anchor: rtl ? .trailing : .leading)
                .animation(motion.animation(reduced: false, duration: 0.32), value: focus)
                .clipShape(shape)
        case .square:
            Rectangle().fill(tint).frame(height: 3).opacity(active ? 1 : 0)
                .frame(maxHeight: .infinity, alignment: .bottom)
        case .fold:
            Fold().fill(focus ? tint : palette.edge).frame(width: 12, height: 12)
                .scaleEffect(x: rtl ? -1 : 1).frame(
                    maxWidth: .infinity, maxHeight: .infinity, alignment: .topTrailing)
        case .ribbon:
            Capsule().fill(tint).frame(height: 4).scaleEffect(
                x: focus ? 0.5 : 0.25, anchor: rtl ? .trailing : .leading
            )
            .padding(.leading, 15).frame(maxHeight: .infinity, alignment: .top)
        case .frame:
            shape.strokeBorder(tint.opacity(focus ? 0.48 : 0.18), lineWidth: 5)
        default: EmptyView()
        }
    }

    @ViewBuilder private var edge: some View {
        switch defaults.border {
        case .underline(let origin, let track):
            underline(origin: origin, track: track)
        case .trace(let route, let gradient):
            tracedBorder(route, gradient: gradient)
        case .searchGlow:
            shape.strokeBorder(
                LinearGradient(
                    colors: [line, focus && !status ? palette.violet : line],
                    startPoint: .leading, endPoint: .trailing),
                lineWidth: width
            )
            .shadow(color: tint.opacity(focus ? 0.38 : 0), radius: focus ? 6 : 0)
        case .brackets:
            Corners(arm: focus ? 18 : 12).stroke(line, lineWidth: max(2, width))
        case .doubleLine(let fixedGap):
            VStack(spacing: focus || fixedGap ? 3 : 1) {
                Rectangle().fill(line).frame(height: width)
                Rectangle().fill(line).frame(height: 1)
            }.frame(maxHeight: .infinity, alignment: .bottom)
        case .gradient where !status:
            shape.strokeBorder(
                LinearGradient(
                    colors: [tint, palette.violet],
                    startPoint: focus ? .topLeading : .leading, endPoint: .bottomTrailing),
                lineWidth: max(width, 1.5))
        case .dashed, .dotted:
            let dotted: Bool = {
                if case .dotted = defaults.border { return true }
                return false
            }()
            let dash: [CGFloat] = dotted ? [0.01, 5] : [4, 3]
            shape.strokeBorder(
                line,
                style: StrokeStyle(
                    lineWidth: max(2, width), lineCap: dotted ? .round : .butt,
                    dash: focus ? [] : dash))
        case .filled:
            if active || options.increasedContrast { shape.strokeBorder(line, lineWidth: width) }
        case .outline, .gradient:
            shape.strokeBorder(line, lineWidth: width)
        }
        if defaults.accent == .perforated {
            HStack {
                Circle().fill(palette.canvas).frame(width: 12, height: 12)
                Spacer()
                Circle().fill(palette.canvas).frame(width: 12, height: 12)
            }.padding(.horizontal, -6)
        }
    }

    private func underline(origin: FocusUnderline.Origin, track: StyleDefaults.Track) -> some View {
        let leading = origin == .leading
        let painted = leading ? active : focus
        return ZStack(alignment: leading ? .center : .bottom) {
            if track != .absent {
                Rectangle().fill(trackColor).frame(
                    height: leading && !status && !options.increasedContrast ? 1 : trackWidth)
            }
            FocusUnderline(origin: origin, rtl: rtl, progress: painted ? 1 : 0)
                .fill(tint)
                .frame(height: leading ? max(2, width) : max(3, trackWidth + 1))
                .environment(\.layoutDirection, .leftToRight)
                .animation(motion.animation(reduced: false, duration: leading ? 0.2 : 0.26), value: painted)
        }.frame(maxHeight: .infinity, alignment: .bottom)
    }

    // Validation persists on the thin track. Focus travel remains independent on every refocus.
    private var trackColor: Color {
        status ? tint : options.increasedContrast ? palette.ink : palette.edge
    }
    private var trackWidth: CGFloat {
        let weight: CGFloat = options.phase == .invalid ? 2 : status ? 1.5 : 1
        return max(0.5, metrics.stroke ?? 1) * weight + (options.increasedContrast ? 1 : 0)
    }
    private func tracedBorder(_ route: FocusTrace.Route, gradient: Bool) -> some View {
        let thickness = max(0.5, metrics.stroke ?? 1) * 3 + (options.increasedContrast ? 1 : 0)
        let end = gradient && !status ? palette.violet : tint
        let duration = focus ? (route == .quarters ? 0.32 : 0.52) : 0.26
        return ZStack {
            shape.strokeBorder(trackColor, lineWidth: trackWidth)
            FocusTrace(
                route: route, radius: radius, inset: thickness / 2, rtl: rtl, progress: focus ? 1 : 0
            )
            .stroke(
                LinearGradient(colors: [tint, end], startPoint: .bottomLeading, endPoint: .topTrailing),
                style: StrokeStyle(lineWidth: thickness, lineCap: .round, lineJoin: .round)
            )
            .environment(\.layoutDirection, .leftToRight)
            .animation(motion == .none ? nil : .easeInOut(duration: duration), value: focus)
        }
    }

    func symbol(_ name: String) -> some View {
        let search = defaults.symbol == .magnifier || defaults.symbol == .glowingLens
        let symbol = search ? "magnifyingglass" : defaults.symbol == .chevron ? "chevron.forward" : name
        let disk = defaults.symbol == .disk || (defaults.symbol == .tile && focus)
        let side: CGFloat =
            defaults.symbol == .orbit || defaults.symbol == .glowingLens
            ? 30 : (defaults.symbol == .tile || defaults.symbol == .disk ? 32 : options.size.dimensions.symbol)
        return Image(systemName: symbol)
            .resizable().scaledToFit().frame(
                width: options.size.dimensions.symbol, height: options.size.dimensions.symbol
            )
            .foregroundStyle(disk ? palette.surface : active ? tint : palette.secondary)
            .frame(width: side, height: side)
            .background {
                if defaults.symbol == .tile {
                    RoundedRectangle(cornerRadius: 9).fill(focus ? tint : palette.well)
                }
                if defaults.symbol == .disk { Circle().fill(tint) }
                if defaults.symbol == .glowingLens { Circle().fill(tint.opacity(focus ? 0.18 : 0.09)) }
                if defaults.symbol == .orbit {
                    Circle().trim(from: 0.12, to: 0.88).stroke(line, lineWidth: 1.75)
                        .rotationEffect(.degrees(motion == .none ? 0 : (focus ? 10 : -30)))
                }
            }
            .rotationEffect(
                .degrees(defaults.symbol == .glowingLens && focus && motion != .none ? (rtl ? 12 : -12) : 0)
            )
            .scaleEffect(defaults.symbol == .disk && focus && motion != .none ? 1.04 : 1)
            .animation(motion.animation(reduced: false, duration: 0.16, ornament: true), value: focus)
            .keyframeAnimator(initialValue: CGFloat(1), trigger: focus) { [focus, motion] view, scale in
                view.scaleEffect(focus && motion != .none ? scale : 1)
            } keyframes: { _ in
                CubicKeyframe(CGFloat(1.06), duration: 0.08)
                CubicKeyframe(CGFloat(1), duration: 0.08)
            }
            .frame(width: defaults.divided ? 48 : side)
            .accessibilityHidden(true)
    }
}

private struct Fold: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.minX, y: r.minY))
        p.addLine(to: CGPoint(x: r.maxX, y: r.maxY))
        p.addLine(to: CGPoint(x: r.minX, y: r.maxY))
        p.closeSubpath()
        return p
    }
}
private struct VerticalRule: Shape {
    func path(in r: CGRect) -> Path {
        var p = Path()
        p.move(to: CGPoint(x: r.midX, y: r.minY))
        p.addLine(to: CGPoint(x: r.midX, y: r.maxY))
        return p
    }
}
private struct Corners: Shape {
    var arm: CGFloat
    var animatableData: CGFloat {
        get { arm }
        set { arm = newValue }
    }
    func path(in r: CGRect) -> Path {
        var p = Path()
        for x in [r.minX, r.maxX] {
            for y in [r.minY, r.maxY] {
                p.move(to: CGPoint(x: x + (x == r.minX ? arm : -arm), y: y))
                p.addLine(to: CGPoint(x: x, y: y))
                p.addLine(to: CGPoint(x: x, y: y + (y == r.minY ? arm : -arm)))
            }
        }
        return p
    }
}
