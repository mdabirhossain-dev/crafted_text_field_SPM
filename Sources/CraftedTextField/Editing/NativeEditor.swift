import SwiftUI

extension FieldView {
    var showCells: Bool {
        #if os(watchOS) || os(tvOS)
            false
        #else
            if let n = kind.code {
                return config.codeCellStyle != .native && eligible && (4...8).contains(n)
                    && !typeSize.isAccessibilitySize
                    && width >= CGFloat(n) * 32 + 44 && value.count <= n
            }
            return false
        #endif
    }
    private func promptText(_ appearance: ResolvedAppearance, lift: LabelLift) -> Text {
        if appearance.movingTitle && !lift.raised { return Text("") }
        let prompt = config.prompt ?? field.prompt
        return Text(verbatim: prompt.map(localized) ?? "").foregroundColor(palette.secondary)
    }
    private var nativeBinding: Binding<String> {
        Binding(get: { focus && selectedCountry == nil ? value : display }, set: edit)
    }
    #if !os(tvOS) && !os(watchOS)
        private var nativeSelection: Binding<TextSelection?> {
            #if os(macOS)
                // AppKit safely clamps native selection on an external text replacement.
                // Preserve the projected binding on this high-frequency editing path.
                $selection
            #else
                Binding(
                    get: {
                        EditorSelection.validated(
                            selection, in: focus && selectedCountry == nil ? value : display)
                    },
                    set: { selection = $0 })
            #endif
        }
    #endif
    private var ltr: Bool {
        kind.code != nil || kind == .email || kind == .url || kind.amount != nil || selectedCountry != nil
    }
    private var descriptionText: String {
        let prompt = (config.prompt ?? field.prompt).map(localized) ?? ""
        var parts = [label.isEmpty ? (prompt.isEmpty ? word("field.title") : prompt) : label]
        if required { parts.append(word("required.label")) }
        if config.readOnly == true { parts.append(word("readonly")) }
        if status.blocking && status != .checking { parts.append(word("invalid.label")) }
        return parts.joined(separator: ", ")
    }
    @ViewBuilder private func input(
        _ promptText: Text, appearance: ResolvedAppearance, tone: Color, lift: LabelLift
    ) -> some View {
        if config.readOnly == true {
            Text(verbatim: protected ? (value.isEmpty ? "" : "••••") : display)
                .selectable(!protected && enabled)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityLabel(descriptionText)
        } else if (kind.password && (!revealed || config.reveal == false || config.secureStyle == .concealed))
            || kind.masked
        {
            SecureField(label, text: nativeBinding, prompt: promptText)
        } else if let country = selectedCountry {
            #if canImport(UIKit) && (os(iOS) || os(visionOS))
                PhoneNativeEditor(
                    display: display,
                    prompt: appearance.movingTitle && !lift.raised
                        ? "" : (config.prompt ?? field.prompt).map(localized) ?? "",
                    label: descriptionText, hint: explanation,
                    color: enabled ? palette.ink : palette.disabled, placeholderColor: palette.secondary,
                    accent: tone, alignment: appearance.alignment, enabled: eligible,
                    focused: Binding(get: { focus }, set: { focus = $0 }),
                    edit: { proposed, caret in
                        editPhone(proposed, country: selectedCountry ?? country, digitCaret: caret)
                    },
                    submit: submit
                )
            #else
                TextField(label, text: nativeBinding, prompt: promptText)
            #endif
        } else {
            #if os(watchOS) || os(tvOS)
                TextField(label, text: nativeBinding, prompt: promptText)
            #else
                TextField(
                    label, text: nativeBinding, selection: nativeSelection, prompt: promptText,
                    axis: kind.lines == nil ? .horizontal : .vertical
                )
                .lineLimit((kind.lines?.lowerBound ?? 0) > 0 ? (kind.lines ?? 1...1) : 1...1)
            #endif
        }
    }
    @ViewBuilder func nativeEditor(_ appearance: ResolvedAppearance, lift: LabelLift, tone: Color) -> some View
    {
        let base =
            input(promptText(appearance, lift: lift), appearance: appearance, tone: tone, lift: lift)
            .plainEditor()
            .traits(kind)
            .focused($focus)
            .onSubmit { if kind.lines == nil { submit() } }
            .accessibilityLabel(descriptionText)
            .accessibilityHint(explanation)
            .privacySensitive(protected)
            .tint(tone)
            .font(
                appearance.defaults.monospace
                    ? .system(.body, design: .monospaced) : (hostFont ?? config.theme.input)
            )
            .multilineTextAlignment(appearance.alignment)
            .environment(\.layoutDirection, ltr ? .leftToRight : direction)
            .frame(maxWidth: .infinity, minHeight: showCells ? 40 : 24)
        if let n = kind.code {
            base
                .accessibilityValue(localized(.package("progress", [value.count, n])))
                .opacity(showCells ? 0.02 : 1)
                .overlay {
                    if showCells {
                        CodeCells(
                            count: n, value: value, masked: kind.masked, focused: focus,
                            palette: palette, tone: tone, trigger: otpEvent, motion: motion,
                            cellStyle: config.codeCellStyle ?? .automatic,
                            waveRevision: completionRevision, completionMotion: resolvedCompletionMotion,
                            maskSize: config.pinMaskSize ?? .medium, maskSymbol: config.pinMaskSymbol ?? .dot
                        )
                        .environment(\.layoutDirection, .leftToRight)
                        .accessibilityHidden(true)
                        .allowsHitTesting(false)
                    }
                }
        } else if protected {
            base.accessibilityValue(value.isEmpty ? "" : word("protected"))
        } else {
            base
        }
    }
}

private struct CodeCells: View {
    let count: Int
    let value: String
    let masked: Bool
    let focused: Bool
    let palette: CraftedPalette
    let tone: Color
    let trigger: Int
    let motion: CraftedMotion
    let cellStyle: CraftedCodeCellStyle
    let waveRevision: UInt64?
    let completionMotion: CraftedCompletionMotion
    let maskSize: CraftedPINMaskSize
    let maskSymbol: CraftedPINMaskSymbol

    private var radius: CGFloat {
        switch cellStyle {
        case .capsule, .orbit: 999
        case .square, .connected, .underline, .minimal, .doubleLine: 0
        case .tile, .frame, .ticket: 5
        default: 8
        }
    }

    private func edge(_ index: Int) -> Color {
        focused && index == value.count ? tone : palette.edge
    }

    @ViewBuilder private func restingCell(_ index: Int) -> some View {
        let current = focused && index == value.count
        let shape = RoundedRectangle(cornerRadius: radius)
        let color = edge(index)
        switch cellStyle {
        case .automatic, .capsule:
            shape.fill(palette.well)
        case .outline, .square, .connected, .grouped, .orbit:
            shape.strokeBorder(color, lineWidth: current ? 2 : 1)
        case .underline, .doubleLine:
            VStack(spacing: 3) {
                Spacer(minLength: 0)
                if cellStyle == .doubleLine { Rectangle().fill(color.opacity(0.5)).frame(height: 1) }
                Rectangle().fill(color).frame(height: current ? 2 : 1)
            }
        case .minimal, .native:
            Color.clear
        case .tile:
            shape.fill(palette.well).overlay(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 2).fill(current ? tone : palette.edge)
                    .frame(width: 8, height: 8).padding(3)
            }
        case .rail:
            shape.fill(palette.well).overlay(alignment: .leading) {
                Capsule().fill(color).frame(width: current ? 4 : 2).padding(.vertical, 6)
            }
        case .split:
            shape.fill(palette.surface).overlay(alignment: .top) {
                Rectangle().fill(palette.well).frame(height: 9)
            }.clipShape(shape).overlay { shape.strokeBorder(color) }
        case .ticket:
            shape.fill(palette.well).overlay {
                VStack {
                    Circle().fill(palette.surface).frame(width: 5, height: 5).offset(y: -2)
                    Spacer()
                    Circle().fill(palette.surface).frame(width: 5, height: 5).offset(y: 2)
                }
            }.overlay { shape.strokeBorder(color, style: StrokeStyle(lineWidth: 1, dash: [4, 2])) }
        case .brackets:
            GeometryReader { proxy in
                let w = proxy.size.width
                let h = proxy.size.height
                let arm = min(8, w / 3)
                Path { path in
                    for x in [CGFloat(1), w - 1] {
                        let d: CGFloat = x == 1 ? 1 : -1
                        path.move(to: .init(x: x + arm * d, y: 1))
                        path.addLine(to: .init(x: x, y: 1))
                        path.addLine(to: .init(x: x, y: min(arm, h / 2)))
                        path.move(to: .init(x: x, y: h - min(arm, h / 2)))
                        path.addLine(to: .init(x: x, y: h - 1))
                        path.addLine(to: .init(x: x + arm * d, y: h - 1))
                    }
                }.stroke(color, lineWidth: current ? 2 : 1)
            }
        case .frame:
            shape.fill(palette.well).overlay {
                shape.strokeBorder(color, lineWidth: current ? 3 : 2).padding(2)
            }
        case .dashed, .dotted:
            shape.strokeBorder(
                color,
                style: StrokeStyle(
                    lineWidth: current ? 2 : 1, lineCap: .round,
                    dash: cellStyle == .dotted ? [1, 4] : [5, 3]))
        case .gradient:
            shape.fill(
                LinearGradient(
                    colors: [palette.well, tone.opacity(0.18)], startPoint: .topLeading,
                    endPoint: .bottomTrailing)
            )
            .overlay { shape.strokeBorder(color) }
        case .trace, .splitTrace, .gradientTrace, .cornerTrace:
            let progress: CGFloat = current || index < value.count ? 1 : 0.2
            shape.strokeBorder(palette.edge.opacity(0.55))
                .overlay {
                    if cellStyle == .gradientTrace {
                        shape.trim(from: 0, to: progress)
                            .stroke(
                                AngularGradient(colors: [tone, tone.opacity(0.2), tone], center: .center),
                                style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    } else if cellStyle == .splitTrace {
                        shape.trim(from: 0, to: progress / 2).stroke(tone, lineWidth: 2)
                        shape.trim(from: 0.5, to: 0.5 + progress / 2).stroke(tone, lineWidth: 2)
                    } else {
                        shape.trim(
                            from: cellStyle == .cornerTrace ? 1 - progress : 0,
                            to: cellStyle == .cornerTrace ? 1 : progress
                        )
                        .stroke(tone, style: StrokeStyle(lineWidth: 2, lineCap: .round))
                    }
                }
                .animation(
                    motion.animation(reduced: motion == .none, duration: 0.24, ornament: true), value: progress)
        case .focusSweep:
            shape.fill(palette.well).overlay(alignment: .leading) {
                GeometryReader { proxy in
                    Rectangle().fill(tone.opacity(0.22))
                        .frame(
                            width: index < value.count ? proxy.size.width : current ? proxy.size.width / 2 : 0)
                }
            }.clipShape(shape).animation(
                motion.animation(reduced: motion == .none, duration: 0.2, ornament: true),
                value: current || index < value.count)
        case .inset:
            shape.fill(palette.edge.opacity(0.35)).overlay {
                shape.fill(palette.surface).padding(3)
            }.overlay { shape.strokeBorder(color) }
        case .badge:
            shape.fill(index < value.count ? tone.opacity(0.16) : palette.well)
                .overlay(alignment: .topTrailing) {
                    Circle().fill(index < value.count ? tone : color).frame(width: 5, height: 5).padding(4)
                }
        }
    }

    private func cellBackground(_ index: Int) -> some View {
        restingCell(index)
            .modifier(
                CompletionEffect(
                    revision: waveRevision, settings: completionMotion, motion: motion,
                    color: tone, radius: radius, index: index, count: count)
            )
            .accessibilityHidden(true)
    }
    var body: some View {
        let characters = Array(value)
        HStack(spacing: cellStyle == .connected ? 0 : 6) {
            ForEach(0..<count, id: \.self) { index in
                let filled = index < characters.count
                if cellStyle == .grouped && index == (count + 1) / 2 {
                    Capsule().fill(palette.edge).frame(width: 3, height: 18)
                }
                Group {
                    if masked {
                        if filled {
                            if maskSymbol == .dot {
                                Circle().fill(palette.ink).frame(
                                    width: maskSize.diameter, height: maskSize.diameter)
                            } else {
                                Text(verbatim: "*")
                                    .font(
                                        .system(
                                            size: maskSize.diameter + 10, weight: .semibold, design: .monospaced
                                        )
                                    )
                                    .foregroundStyle(palette.ink)
                            }
                        } else {
                            Color.clear.frame(width: maskSize.diameter, height: maskSize.diameter)
                        }
                    } else {
                        Text(verbatim: filled ? String(characters[index]) : " ")
                            .font(.body.monospacedDigit().weight(.medium))
                    }
                }
                .frame(maxWidth: .infinity, minHeight: 40)
                .background { cellBackground(index) }
                .overlay(alignment: .bottom) {
                    if focused && index == characters.count && cellStyle != .underline {
                        Capsule().fill(tone).frame(height: 2).padding(.horizontal, 4)
                    }
                }
                .keyframeAnimator(initialValue: CGFloat(1), trigger: trigger) { view, scale in
                    view.scaleEffect(index == characters.count - 1 && motion != .none ? scale : 1)
                } keyframes: { _ in
                    LinearKeyframe(CGFloat(0.96), duration: 0.02)
                    CubicKeyframe(CGFloat(1.04), duration: 0.06)
                    CubicKeyframe(CGFloat(1), duration: 0.07)
                }
            }
        }
    }
}
