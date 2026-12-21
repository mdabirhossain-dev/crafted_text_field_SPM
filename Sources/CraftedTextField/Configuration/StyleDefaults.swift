import SwiftUI

/// The exhaustive mapping is the only place where a named style selects rendering features.
struct StyleDefaults {
    enum Surface { case standard, transparent, well, recessed, elevated, offset, material, soft, spotlight }
    enum Border {
        case outline, filled, gradient, dashed, dotted, brackets
        case underline(FocusUnderline.Origin, Track)
        case doubleLine(fixedGap: Bool)
        case trace(FocusTrace.Route, gradient: Bool)
        case searchGlow
    }
    enum Track { case absent, leading, centered, solid }
    enum Accent { case none, rail, divided, perforated, square, fold, ribbon, frame, sweep }
    enum Symbol { case normal, hidden, tile, orbit, disk, magnifier, glowingLens, chevron }
    enum Caption { case none, notched, badge, stacked, banner }

    let radius: CGFloat
    var surface: Surface = .standard
    var border: Border = .outline
    var accent: Accent = .none
    var symbol: Symbol = .normal
    var title: CraftedTitle = .above
    var caption: Caption = .none
    var horizontal: CGFloat?
    var height: CGFloat?
    var alignment: TextAlignment = .leading
    var monospace = false
    var ink = false
    var halo = true

    var divided: Bool { accent == .divided || accent == .perforated }
    var edgeCaption: Bool { caption == .notched || caption == .badge }
    var supportsFloatingEdge: Bool {
        switch border {
        case .outline, .gradient, .dashed, .dotted, .trace, .searchGlow: true
        default: false
        }
    }
    var traceRoute: FocusTrace.Route? {
        if case .trace(let route, _) = border { return route }
        return nil
    }
}

extension CraftedStyle {
    var defaults: StyleDefaults {
        switch self {
        case .adaptive: .init(radius: 14)
        case .tile: .init(radius: 14, symbol: .tile)
        case .orbit: .init(radius: 18, symbol: .orbit)
        case .rail: .init(radius: 10, accent: .rail)
        case .split: .init(radius: 12, accent: .divided)
        case .ticket: .init(radius: 12, accent: .perforated)
        case .brackets: .init(radius: 4, border: .brackets)
        case .outline: .init(radius: 12, surface: .transparent)
        case .filled: .init(radius: 12, surface: .well, border: .filled)
        case .underline: .init(radius: 0, surface: .transparent, border: .underline(.leading, .leading))
        case .floating: .init(radius: 14, title: .floating)
        case .notched: .init(radius: 12, title: .automatic, caption: .notched)
        case .capsule: .init(radius: 999, horizontal: 20)
        case .plain:
            .init(radius: 0, surface: .transparent, border: .underline(.leading, .absent), symbol: .hidden)
        case .square: .init(radius: 0, accent: .square)
        case .soft: .init(radius: 18, surface: .soft)
        case .elevated: .init(radius: 14, surface: .elevated)
        case .inset: .init(radius: 12, surface: .recessed)
        case .doubleLine: .init(radius: 10, border: .doubleLine(fixedGap: false))
        case .dashed: .init(radius: 12, border: .dashed)
        case .dotted: .init(radius: 16, border: .dotted)
        case .gradient: .init(radius: 16, border: .gradient)
        case .material: .init(radius: 18, surface: .material)
        case .monochrome: .init(radius: 8, ink: true)
        case .pillIcon: .init(radius: 999, symbol: .disk)
        case .badge: .init(radius: 14, title: .automatic, caption: .badge)
        case .banner: .init(radius: 12, title: .automatic, caption: .banner)
        case .inline: .init(radius: 10, title: .inline)
        case .stacked: .init(radius: 14, surface: .well, title: .automatic, caption: .stacked)
        case .ledger: .init(radius: 6, border: .doubleLine(fixedGap: true), alignment: .trailing)
        case .terminal: .init(radius: 8, symbol: .chevron, monospace: true)
        case .searchBar: .init(radius: 999, surface: .well, symbol: .magnifier, height: 48)
        case .cornerFold: .init(radius: 8, accent: .fold)
        case .ribbon: .init(radius: 12, accent: .ribbon)
        case .offset: .init(radius: 10, surface: .offset)
        case .frame: .init(radius: 6, accent: .frame)
        case .spotlight: .init(radius: 16, surface: .spotlight)
        case .slideUp: .init(radius: 12, title: .slideUp)
        case .shrinkUp: .init(radius: 16, surface: .well, title: .shrinkUp)
        case .centerUnderline:
            .init(radius: 0, surface: .transparent, border: .underline(.center, .centered), halo: false)
        case .splitUnderline:
            .init(radius: 0, surface: .well, border: .underline(.split, .solid), halo: false)
        case .trace: .init(radius: 14, border: .trace(.circuit, gradient: false), halo: false)
        case .splitTrace: .init(radius: 20, border: .trace(.split, gradient: false), halo: false)
        case .gradientTrace: .init(radius: 24, border: .trace(.bottom, gradient: true), halo: false)
        case .cornerTrace: .init(radius: 8, border: .trace(.quarters, gradient: false), halo: false)
        case .focusSweep: .init(radius: 10, accent: .sweep)
        case .searchGlow:
            .init(
                radius: 999, surface: .well, border: .searchGlow, symbol: .glowingLens, height: 48, halo: false)
        case .floatingEdge: .init(radius: 12, title: .floatingEdge)
        }
    }
}

/// Sparse metrics and title overrides are applied after the named defaults.
struct ResolvedAppearance {
    let defaults: StyleDefaults
    let metrics: CraftedMetrics
    let size: CraftedSize
    let placement: CraftedTitle
    let icon: Bool
    let inset: CGFloat

    init(
        style: CraftedStyle, metrics: CraftedMetrics, size: CraftedSize, title: CraftedTitle?,
        custom: Bool, narrow: Bool, code: Bool, affix: Bool, iconAllowed: Bool, width: CGFloat,
        longTitle: Bool = false
    ) {
        let defaults = style.defaults
        self.defaults = defaults
        self.metrics = metrics
        self.size = size
        let desired = title.flatMap { $0 == .automatic ? nil : $0 } ?? defaults.title
        if desired == .hidden {
            placement = .hidden
        } else if custom || narrow || code || (longTitle && desired != .above) {
            placement = .above
        } else if desired == .inline && width * 0.65 - (affix ? 116 : 86) < 140 {
            placement = .above
        } else if desired == .floatingEdge && !defaults.supportsFloatingEdge {
            placement = .floating
        } else {
            placement = desired
        }
        icon = defaults.symbol != .hidden && placement != .inline && !narrow && !code && !affix && iconAllowed
        inset = max(0, metrics.horizontal ?? (code || narrow ? 8 : defaults.horizontal ?? size.dimensions.h))
    }

    var radius: CGFloat {
        if let radius = metrics.radius { return max(0, radius) }
        return defaults.radius == 0 ? 0 : max(0, defaults.radius + size.dimensions.radius - 14)
    }
    var alignment: TextAlignment { metrics.alignment ?? defaults.alignment }
    var edgeMovingTitle: Bool { placement == .floatingEdge }
    var movingTitle: Bool {
        placement == .floating || placement == .slideUp || placement == .shrinkUp || edgeMovingTitle
    }
    var caption: StyleDefaults.Caption { placement == .automatic ? defaults.caption : .none }
    var minHeight: CGFloat {
        let baseline = defaults.height ?? size.dimensions.height
        let height = metrics.height ?? baseline
        return (movingTitle && !edgeMovingTitle) || caption == .stacked ? max(66, height) : height
    }
}
