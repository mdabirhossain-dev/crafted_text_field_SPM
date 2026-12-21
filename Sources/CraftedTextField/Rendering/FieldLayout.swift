import SwiftUI

private struct EdgeEditorBounds: PreferenceKey {
    static var defaultValue: Anchor<CGRect>? { nil }
    static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
        value = nextValue() ?? value
    }
}

extension FieldView {
    var palette: CraftedPalette { scheme == .dark ? config.theme.dark : config.theme.light }
    var motion: CraftedMotion { reduced || !eligible ? .none : (config.motion ?? config.theme.motion) }
    var size: CraftedSize { config.size ?? .regular }
    var metrics: CraftedMetrics {
        var result = config.theme.metrics
        result.merge(config.metrics)
        return result
    }
    var style: CraftedStyle {
        let requested = config.style ?? .adaptive
        if let legacy = field.legacy { return requested.resolved(for: legacy) }
        return requested
    }
    var narrow: Bool {
        #if os(watchOS)
            true
        #else
            typeSize.isAccessibilitySize || width < 260
        #endif
    }
    var phase: CraftedStyleConfiguration.Phase {
        if !enabled { return .disabled }
        if !eligible { return .readOnly }
        switch status {
        case .neutral: return .neutral
        case .valid: return .valid
        case .checking: return .checking
        case .issue(let issue): return issue.severity == .error ? .invalid : .warning
        }
    }
    private func tone(for appearance: ResolvedAppearance) -> Color {
        switch phase {
        case .disabled, .readOnly: palette.disabled
        case .invalid: palette.error
        case .warning: palette.warning
        case .valid: palette.success
        default: appearance.defaults.ink ? palette.ink : palette.accent
        }
    }
    private var appearance: ResolvedAppearance {
        .init(
            style: style, metrics: metrics, size: size, title: config.title,
            custom: config.custom != nil, narrow: narrow, code: kind.code != nil,
            affix: kind.affix != nil,
            iconAllowed: config.icons != false && config.leading == nil && selectedCountry == nil, width: width,
            longTitle: CGFloat(max(label.count, ((config.prompt ?? field.prompt).map(localized) ?? "").count))
                * labelHeight * 0.58 > max(0, width - 144))
    }
    private func titled(_ title: String) -> Text {
        let text = Text(verbatim: title)
        guard required && config.requiredMarker != false else { return text }
        let marker = Text(verbatim: " *").foregroundColor(config.requiredMarkerColor ?? palette.error)
        return Text("\(text)\(marker)")
    }
    private var caption: some View {
        titled(label)
            .font(config.theme.title)
            .foregroundStyle(enabled ? palette.ink : palette.disabled)
            .fixedSize(horizontal: false, vertical: true)
            .accessibilityHidden(true)
    }
    private var target: CGFloat {
        #if os(tvOS)
            72
        #elseif os(visionOS)
            60
        #else
            44
        #endif
    }
    private var actionVisible: Bool {
        let policy = config.clear ?? .whileEditing
        return eligible && !value.isEmpty && (policy == .always || (focus && policy == .whileEditing))
    }
    private var secureStyle: CraftedSecureStyle { config.secureStyle ?? .automatic }
    private var canReveal: Bool {
        kind.password && config.reveal != false && secureStyle.allowsReveal && eligible
    }
    private var inlineReveal: Bool { canReveal && secureStyle != .split }
    private var revealWidth: CGFloat {
        inlineReveal && secureStyle == .inline && !narrow ? target + 22 : target
    }
    private var criteria: [Bool] {
        [
            value.count >= 8, value.contains(where: \.isUppercase),
            value.contains(where: \.isNumber),
            value.contains(where: { !$0.isLetter && !$0.isNumber && !$0.isWhitespace }),
        ]
    }

    private var hasAccessory: Bool {
        kind.code == nil || !eligible
    }
    private func options(for appearance: ResolvedAppearance) -> CraftedStyleConfiguration {
        var slots: Set<CraftedStyleConfiguration.Slot> = [.editor]
        if appearance.icon || config.leading?.make != nil || kind.affix != nil || selectedCountry != nil {
            slots.insert(.leading)
        }
        if hasAccessory || config.trailing?.make != nil || config.terminal?.make != nil {
            slots.insert(.trailing)
        }
        return .init(
            phase: phase, focused: focus, size: size, direction: direction, reducedMotion: motion == .none,
            reducedTransparency: opaque, increasedContrast: contrast == .increased,
            largeText: typeSize.isAccessibilitySize,
            slots: slots, tint: tone(for: appearance), palette: palette)
    }
    var layout: some View {
        let appearance = appearance
        let options = options(for: appearance)
        let chrome = Chrome(appearance: appearance, options: options, motion: motion)
        return VStack(alignment: .leading, spacing: 6) {
            if appearance.placement == .above { caption }
            mainRow(chrome)
                .modifier(
                    CompletionEffect(
                        revision: showCells ? nil : completionRevision, settings: resolvedCompletionMotion,
                        motion: motion, color: tone(for: appearance), radius: appearance.radius
                    )
                )
                .padding(
                    .top,
                    appearance.edgeMovingTitle
                        ? labelHeight / 2 + 4
                        : appearance.caption == .badge || appearance.caption == .notched ? 12 : 0
                )
                .keyframeAnimator(initialValue: CGFloat(0), trigger: shake) { [motion] view, x in
                    view.offset(x: motion == .none ? 0 : x)
                } keyframes: { _ in
                    LinearKeyframe(CGFloat(-4), duration: 0.052)
                    LinearKeyframe(CGFloat(4), duration: 0.052)
                    LinearKeyframe(CGFloat(-2), duration: 0.052)
                    LinearKeyframe(CGFloat(2), duration: 0.052)
                    LinearKeyframe(CGFloat(0), duration: 0.052)
                }
            if countryPickerOpen && eligible, let country = selectedCountry {
                PhoneCountryList(countries: field.phoneCountries, selected: country, palette: palette) {
                    selected in
                    setCountry(selected)
                    withAnimation(motion.animation(reduced: reduced, duration: 0.18)) {
                        countryPickerOpen = false
                    }
                    focus = true
                }
                .transition(motion == .none ? .identity : .opacity.combined(with: .offset(y: -5)))
            }
            support(tone: options.tint)
        }
        .foregroundStyle(enabled ? palette.ink : palette.disabled)
    }
    private func mainRow(_ chrome: Chrome) -> some View {
        let appearance = chrome.appearance
        let tone = chrome.options.tint
        let inset = appearance.inset
        return VStack(alignment: .leading, spacing: 0) {
            if appearance.caption == .banner {
                caption.padding(.vertical, 4).padding(.horizontal, inset)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(
                        focus ? tone.opacity(0.15) : palette.well,
                        in: UnevenRoundedRectangle(topLeadingRadius: 12, topTrailingRadius: 12)
                    )
                    .padding(1)
            }
            if let custom = config.custom {
                custom.render(decoratedContent(chrome))
            } else {
                row(chrome)
            }
        }
        .background { if config.custom == nil { chrome } }
        .overlay(alignment: .topLeading) {
            if appearance.caption == .notched || appearance.caption == .badge {
                caption.padding(.horizontal, 6).padding(.vertical, 2)
                    .background(
                        appearance.caption == .notched
                            ? palette.surface : focus ? palette.well.mix(with: tone, by: 0.18) : palette.well,
                        in: RoundedRectangle(cornerRadius: 5)
                    )
                    .padding(.leading, 14).offset(y: -12).allowsHitTesting(false)
            }
        }
        .overlayPreferenceValue(EdgeEditorBounds.self) { anchor in
            if appearance.edgeMovingTitle, let anchor {
                GeometryReader { proxy in
                    edgeMovingCaption(chrome, editor: proxy[anchor], shell: proxy.size)
                }
                .allowsHitTesting(false)
                .accessibilityHidden(true)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture { if eligible { focus = true } }
        #if !os(tvOS) && !os(watchOS)
            .onHover { inside in hovering = inside }
        #endif
        .overlay {
            if hovering && !focus && eligible {
                RoundedRectangle(cornerRadius: chrome.radius).fill(tone.opacity(0.04)).allowsHitTesting(false)
            }
        }
    }

    private func decoratedContent(_ chrome: Chrome) -> CraftedStyleConfiguration {
        var context = chrome.options
        context.content = AnyView(row(chrome))
        return context
    }
    private func row(_ chrome: Chrome) -> some View {
        let appearance = chrome.appearance
        let metrics = appearance.metrics
        let inset = appearance.inset
        let tone = chrome.options.tint
        let icon = appearance.icon
        let divided = config.custom == nil && icon && appearance.defaults.divided
        return HStack(spacing: max(0, metrics.spacing ?? (narrow ? 4 : size.dimensions.gap))) {
            if appearance.placement == .inline {
                caption.frame(maxWidth: width * 0.35, alignment: .leading).layoutPriority(2)
            }
            if let slot = config.leading {
                if let make = slot.make { make().disabled(!eligible) }
            } else if let country = selectedCountry {
                countryButton(country)
                    .layoutPriority(2)
            } else if let affix = kind.affix {
                Text(verbatim: affix).font(.subheadline.weight(.medium)).foregroundStyle(palette.secondary)
            } else if icon {
                chrome.symbol(config.theme.symbols[kind.symbol] ?? kind.symbol)
            }
            VStack(alignment: .leading, spacing: 2) {
                if appearance.caption == .stacked {
                    caption.foregroundStyle(focus ? tone : palette.secondary)
                }
                editorWithCaption(appearance, tone: tone)
            }
            .layoutPriority(1)
            if hasAccessory { accessory(tone: tone) }
            if !narrow, let make = config.trailing?.make { make().disabled(!eligible) }
            if let make = config.terminal?.make { make().disabled(!eligible).layoutPriority(2) }
        }
        .padding(.leading, divided || config.custom != nil ? 0 : inset).padding(
            .trailing, config.custom == nil ? inset : 0
        )
        .padding(.vertical, max(0, (metrics.vertical ?? size.dimensions.v) - 6))
        .frame(minHeight: max(target, appearance.minHeight))
    }

    private func editorWithCaption(_ appearance: ResolvedAppearance, tone: Color) -> some View {
        let state = LabelLift(placement: appearance.placement, focused: focus, hasText: !value.isEmpty)
        let floating = appearance.movingTitle && !appearance.edgeMovingTitle
        let legacy = appearance.placement == .floating
        let reserve = floating ? (legacy ? 16 : labelHeight + 2) : 0
        let top = legacy || state.raised ? reserve : reserve / 2
        return
            nativeEditor(appearance, lift: state, tone: tone)
            .anchorPreference(key: EdgeEditorBounds.self, value: .bounds) {
                appearance.edgeMovingTitle ? $0 : nil
            }
            .padding(.top, top)
            .padding(.bottom, reserve - top)
            .overlay(alignment: legacy ? .leading : .topLeading) {
                if floating {
                    let hint = (config.prompt ?? field.prompt).map(localized)
                    let title = state.text(title: label, prompt: hint)
                    titled(title)
                        .font(config.theme.title)
                        .lineLimit(legacy ? nil : 1)
                        .foregroundStyle(
                            legacy
                                ? (enabled ? palette.ink : palette.disabled)
                                : (!eligible
                                    ? palette.disabled : focus && state.raised ? tone : palette.secondary)
                        )
                        .fixedSize(horizontal: false, vertical: true)
                        .frame(height: legacy ? nil : labelHeight)
                        .scaleEffect(state.scale, anchor: .leading)
                        .offset(y: legacy ? (state.raised ? -9 : 0) : (state.raised ? 0 : reserve / 2 + 2))
                        .animation(
                            motion.animation(
                                reduced: reduced, duration: legacy ? 0.18 : 0.2, ornament: !legacy),
                            value: state.raised
                        )
                        .allowsHitTesting(false)
                        .accessibilityHidden(true)
                }
            }
    }

    private func edgeMovingCaption(_ chrome: Chrome, editor: CGRect, shell: CGSize) -> some View {
        let state = LabelLift(placement: .floatingEdge, focused: focus, hasText: !value.isEmpty)
        let geometry = EdgeLabelPosition(
            editor: editor, shell: shell, radius: chrome.radius, raised: state.raised,
            rtl: direction == .rightToLeft)
        let hint = (config.prompt ?? field.prompt).map(localized)
        return titled(state.text(title: label, prompt: hint))
            .font(config.theme.title)
            .lineLimit(1)
            .foregroundStyle(
                !eligible ? palette.disabled : focus && state.raised ? chrome.options.tint : palette.secondary
            )
            .padding(.horizontal, 5)
            .padding(.vertical, 2)
            .background {
                RoundedRectangle(cornerRadius: 4).fill(chrome.captionBackdrop)
                    .opacity(state.raised ? 1 : 0)
            }
            .scaleEffect(state.scale, anchor: .leading)
            .frame(width: geometry.width, alignment: .leading)
            .padding(.leading, geometry.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
            .frame(height: labelHeight + 4)
            .position(x: shell.width / 2, y: geometry.centerY)
            .animation(motion.animation(reduced: reduced, duration: 0.2), value: state.raised)
    }

    @ViewBuilder private func accessory(tone: Color) -> some View {
        ZStack {
            if !eligible {
                Image(systemName: "lock.fill").accessibilityHidden(true)
            } else if inlineReveal {
                revealAction
            } else if actionVisible {
                clearAction
                    .transition(motion == .none ? .identity : .opacity.combined(with: .scale(scale: 0.8)))
            } else {
                indicator.accessibilityHidden(true)
            }
        }
        .frame(width: revealWidth, height: target)
        .foregroundStyle(status == .neutral ? palette.secondary : tone)
        .animation(motion.animation(reduced: reduced, duration: 0.12), value: actionVisible)
        .animation(motion.animation(reduced: reduced, duration: 0.22), value: phase == .valid)
    }

    private func countryButton(_ country: CraftedPhoneCountry) -> some View {
        Button {
            if !countryPickerOpen { focus = false }
            withAnimation(motion.animation(reduced: reduced, duration: 0.18)) { countryPickerOpen.toggle() }
        } label: {
            HStack(spacing: 4) {
                Text(country.flag).font(.title3)
                Text(country.callingCode).font(config.theme.support.weight(.semibold)).monospacedDigit()
                Image(systemName: "chevron.down").font(.caption2.weight(.semibold))
                    .rotationEffect(.degrees(countryPickerOpen ? 180 : 0))
            }
            .fixedSize(horizontal: true, vertical: false)
            .padding(.horizontal, 6)
            .frame(minHeight: target)
            .background(palette.well, in: RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
        .disabled(!eligible)
        .accessibilityLabel(country.name(in: locale) + ", " + country.callingCode)
        .accessibilityHint(word("country.choose"))
        .accessibilityIdentifier("crafted-country-picker")
    }

    private var resolvedClearStyle: CraftedClearStyle {
        if let chosen = config.clearStyle, chosen != .automatic { return chosen }
        if let search = config.searchStyle {
            switch search {
            case .tile: return .tile
            case .orbit: return .orbit
            case .capsule: return .capsule
            case .outline: return .outline
            case .minimal: return .plain
            default: break
            }
        }
        switch style {
        case .tile, .square, .frame, .ticket: return .tile
        case .orbit: return .orbit
        case .capsule, .pillIcon, .searchBar, .searchGlow: return .capsule
        case .outline, .brackets, .dashed, .dotted, .trace, .splitTrace, .gradientTrace, .cornerTrace:
            return .outline
        case .plain, .underline, .centerUnderline, .splitUnderline: return .plain
        case .soft, .material, .inset: return .soft
        default: return .filled
        }
    }
    private var clearAction: some View {
        let treatment = resolvedClearStyle
        return Button(action: clear) {
            Group {
                if treatment == .text {
                    Text(word("action.clear.short")).font(config.theme.support.weight(.medium)).lineLimit(1)
                        .minimumScaleFactor(0.65)
                } else {
                    Image(
                        systemName: treatment == .filled
                            ? "xmark.circle.fill" : treatment == .circle ? "xmark.circle" : "xmark"
                    )
                    .font(
                        .system(size: treatment == .filled || treatment == .circle ? 19 : 12, weight: .semibold)
                    )
                    .frame(width: 27, height: 27)
                    .background {
                        switch treatment {
                        case .tile: RoundedRectangle(cornerRadius: 6).fill(palette.well)
                        case .capsule: Capsule().fill(palette.accent.opacity(0.14))
                        case .soft: Circle().fill(palette.secondary.opacity(0.14))
                        default: EmptyView()
                        }
                    }
                    .overlay {
                        if treatment == .orbit { Circle().strokeBorder(palette.accent, lineWidth: 1.4) }
                        if treatment == .outline {
                            RoundedRectangle(cornerRadius: 7).strokeBorder(palette.edge)
                        }
                    }
                }
            }
            .frame(minWidth: target, minHeight: target)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(word("action.clear"))
        .accessibilityIdentifier("crafted-clear")
        .touchFeedback()
    }
    private var revealAction: some View {
        Button(action: toggleReveal) {
            Group {
                if secureStyle == .inline && !narrow {
                    Text(word(revealed ? "secure.hide" : "secure.show"))
                        .font(config.theme.support.weight(.semibold))
                } else if secureStyle == .split {
                    Label(
                        word(revealed ? "secure.hide" : "secure.show"),
                        systemImage: revealed ? "eye.slash" : "eye"
                    )
                    .font(config.theme.support.weight(.semibold))
                } else {
                    Image(
                        systemName: secureStyle == .shield
                            ? (revealed ? "lock.open.fill" : "lock.shield") : (revealed ? "eye.slash" : "eye")
                    )
                    .font(.body.weight(.medium))
                    .frame(width: 32, height: 32)
                    .background {
                        if secureStyle == .tile { RoundedRectangle(cornerRadius: 7).fill(palette.well) }
                        if secureStyle == .capsule { Capsule().fill(palette.accent.opacity(0.15)) }
                    }
                    .overlay {
                        if secureStyle == .orbit { Circle().strokeBorder(palette.accent, lineWidth: 1.5) }
                        if secureStyle == .outline {
                            RoundedRectangle(cornerRadius: 7).strokeBorder(palette.edge)
                        }
                    }
                }
            }
            .frame(minWidth: target, minHeight: target)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(word(revealed ? "hide" : "show"))
        .touchFeedback()
    }

    @ViewBuilder private var secureGuidance: some View {
        if kind.password && eligible {
            if secureStyle == .meter {
                let score = criteria.filter { $0 }.count
                HStack(spacing: 4) {
                    ForEach(0..<4, id: \.self) { index in
                        Capsule().fill(index < score ? palette.accent : palette.well).frame(height: 5)
                    }
                }
                .accessibilityHidden(true)
                Text(localized(.package("secure.criteria", [score, 4])))
                    .foregroundStyle(palette.secondary)
            } else if secureStyle == .checklist {
                ForEach(
                    Array(zip(["secure.length", "secure.upper", "secure.number", "secure.symbol"], criteria)),
                    id: \.0
                ) { item in
                    Label(word(item.0), systemImage: item.1 ? "checkmark.circle.fill" : "circle")
                        .foregroundStyle(item.1 ? palette.success : palette.secondary)
                }
            }
            if canReveal && secureStyle == .split { revealAction }
        }
    }

    private func action(_ image: String, _ title: String, _ handler: @escaping () -> Void) -> some View {
        Button(action: handler) {
            Image(systemName: image).frame(width: target, height: target).contentShape(Rectangle())
        }.buttonStyle(.plain).accessibilityLabel(title).touchFeedback()
    }
    @ViewBuilder private var indicator: some View {
        switch phase {
        case .invalid: Image(systemName: "exclamationmark.circle.fill")
        case .warning: Image(systemName: "exclamationmark.triangle.fill")
        case .valid:
            Image(systemName: "checkmark.circle.fill")
                .transition(motion == .none ? .identity : .opacity.combined(with: .scale))
        case .checking: ProgressView().controlSize(.small)
        default: EmptyView()
        }
    }
    private var needsDone: Bool {
        switch kind {
        case .amount, .phone, .otp, .notes: true
        default: false
        }
    }
    @ViewBuilder private var counter: some View {
        if let n = limit.count, config.counter != false, !protected {
            Text(verbatim: localized(.package("counter", [value.count, n]))).monospacedDigit()
        }
    }
    private func support(tone: Color) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            if narrow, let make = config.trailing?.make { make().disabled(!eligible) }
            HStack(alignment: .firstTextBaseline, spacing: 6) {
                if (canReveal || actionVisible || !hasAccessory) && status != .neutral {
                    indicator.accessibilityHidden(true)
                }
                if !explanation.isEmpty || config.reserveMessage != false {
                    Text(verbatim: explanation.isEmpty ? " " : explanation)
                        .fixedSize(horizontal: false, vertical: true)
                        .id(explanation).accessibilityHidden(true)
                        .transition(motion == .none ? .identity : .opacity.combined(with: .offset(y: 4)))
                }
                Spacer(minLength: 0)
                if !narrow { counter }
                if undo.available && !status.blocking && !narrow { undoAction }
            }
            .foregroundStyle(status == .neutral ? palette.secondary : tone)
            .animation(motion == .none ? nil : .easeInOut(duration: 0.18), value: status)
            if narrow { counter }
            secureGuidance
            if kind.code != nil && actionVisible {
                clearAction
            }
            if undo.available && (status.blocking || narrow) { undoAction }
            if eligible && ((needsDone && focus) || (canReveal && actionVisible)) {
                HStack {
                    if canReveal && actionVisible {
                        clearAction
                    }
                    Spacer()
                    if needsDone && focus { Button(word("done"), action: done).frame(minHeight: target) }
                }
            }
        }
        .font(config.theme.support)
        .animation(motion.animation(reduced: reduced, duration: 0.14), value: undo.available)
    }
    private var undoAction: some View {
        Button(word("action.undo"), action: restore).frame(minHeight: target).foregroundStyle(palette.accent)
    }
}
