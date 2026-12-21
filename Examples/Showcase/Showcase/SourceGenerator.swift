import CraftedTextField
import SwiftUI

enum ExamplePreset: String, CaseIterable {
    case email, name, password, newPassword, otp, pin, amount, phone, url, search, multiline, username,
        reference
    var expression: String {
        switch self {
        case .amount: return #"CraftedTextField.amount(text: $draft, currency: "BDT")"#
        case .reference:
            return
                ##"CraftedTextField("Reference", text: $draft, prompt: "AB-1234").craftedRules([.regex(#"[A-Z]{2}-[0-9]{4}"#)])"##
        default: return "CraftedTextField.\(rawValue)(text: $draft)"
        }
    }
    @MainActor func editor(_ text: Binding<String>) -> CraftedTextField {
        switch self {
        case .name: .name(text: text)
        case .email: .email(text: text)
        case .password: .password(text: text)
        case .newPassword: .newPassword(text: text)
        case .otp: .otp(text: text)
        case .pin: .pin(text: text)
        case .amount: .amount(text: text, currency: "BDT")
        case .phone: .phone(text: text)
        case .url: .url(text: text)
        case .search: .search(text: text)
        case .multiline: .multiline(text: text)
        case .username: .username(text: text)
        case .reference: CraftedTextField("Reference", text: text, prompt: "AB-1234")
        }
    }
}

enum DemoMessage: String, CaseIterable {
    case automatic, success, advisory, error
    var value: CraftedMessage? {
        switch self {
        case .automatic: nil
        case .success: .success("Ready to use.")
        case .advisory: .advisory("Double-check this entry.")
        case .error: .error("Please correct this entry.")
        }
    }
    var source: String {
        switch self {
        case .automatic: "nil"
        case .success: #".success("Ready to use.")"#
        case .advisory: #".advisory("Double-check this entry.")"#
        case .error: #".error("Please correct this entry.")"#
        }
    }
}
enum Appearance: String, CaseIterable { case system, light, dark }
enum Language: String, CaseIterable { case en, bn, ar }
enum Accent: String, CaseIterable { case standard, indigo, teal, orange }

/// Contains settings only. There is deliberately no property for a field value.
struct Studio {
    var preset = ExamplePreset.email
    var style = CraftedStyle.adaptive
    var title = CraftedTitle.automatic
    var codeWave = false
    var completionEnabled = true
    var completion = CraftedCompletionAnimation.automatic
    var completionDuration = 0.28
    var completionStagger = 0.045
    var clearStyle = CraftedClearStyle.automatic
    var maskSize = CraftedPINMaskSize.medium
    var maskSymbol = CraftedPINMaskSymbol.dot
    var markerTint = Accent.standard
    var codeCell = CraftedCodeCellStyle.automatic
    var secureStyle = CraftedSecureStyle.automatic
    var searchStyle = CraftedSearchStyle.automatic
    var codeLength: Int? = nil
    var radius: Double? = nil
    var stroke: Double? = nil
    var motion = CraftedMotion.smooth
    var haptics = CraftedHaptics.off
    var validation = ValidationTrigger.onBlur
    var size = CraftedSize.regular
    var clear = CraftedClear.whileEditing
    var message = DemoMessage.automatic
    var appearance = Appearance.system
    var language = Language.en
    var accent = Accent.standard
    var required = false
    var undo = true
    var rtl = false
    var limit = 0
    var prefix = ""
    var suffix = ""
    var helper = "Use your preferred address."
    var isCode: Bool { preset == .otp || preset == .pin }
    var isSecure: Bool { preset == .password || preset == .newPassword }
    var resolvedCodeLength: Int { codeLength ?? (preset == .pin ? 4 : 6) }
    var metrics: CraftedMetrics {
        .init(radius: radius.map { CGFloat($0) }, stroke: stroke.map { CGFloat($0) })
    }
    var theme: CraftedTheme {
        var theme = CraftedTheme()
        if accent != .standard {
            let color: Color = accent == .teal ? .teal : accent == .orange ? .orange : .indigo
            theme.light.accent = color
            theme.dark.accent = color
        }
        return theme
    }
    var scheme: ColorScheme? { appearance == .system ? nil : appearance == .dark ? .dark : .light }
    var options: CraftedConfiguration {
        var result = CraftedConfiguration(
            style: style, size: size, validation: validation, motion: motion, haptics: haptics,
            required: required, clear: clear, undo: undo)
        result.clearStyle = clearStyle
        result.pinMaskSize = maskSize
        result.pinMaskSymbol = maskSymbol
        if markerTint != .standard {
            result.requiredMarkerColor = markerTint == .teal ? .teal : markerTint == .orange ? .orange : .indigo
        }
        if completionEnabled && (isCode || isSecure) {
            result.completionMotion = .init(
                completion, duration: completionDuration, stagger: completionStagger)
        }
        return result
    }
    static func literal(_ string: String) -> String {
        var result = "\""
        for scalar in string.unicodeScalars {
            switch scalar {
            case "\\": result += "\\\\"
            case "\"": result += "\\\""
            case "\n": result += "\\n"
            case "\t": result += "\\t"
            case "\r": result += "\\r"
            default:
                if scalar.value < 32 || scalar.value == 127 || (0x202A...0x202E).contains(scalar.value) {
                    result += "\\u{" + String(scalar.value, radix: 16) + "}"
                } else {
                    result.unicodeScalars.append(scalar)
                }
            }
        }
        return result + "\""
    }

    @MainActor private func editor(_ text: Binding<String>) -> CraftedTextField {
        switch preset {
        case .otp: .otp(text: text, length: resolvedCodeLength)
        case .pin: .pin(text: text, length: resolvedCodeLength)
        default: preset.editor(text)
        }
    }

    @MainActor @ViewBuilder private func previewEditor(_ text: Binding<String>) -> some View {
        if preset == .search {
            CraftedSearchBar(text: text, onSubmit: { _ in })
        } else {
            editor(text)
        }
    }

    @MainActor func preview(text: Binding<String>) -> some View {
        previewEditor(text)
            .craftedConfiguration(options)
            .craftedTitle(title)
            .craftedCodeWave(isCode && codeWave)
            .craftedCodeCellStyle(codeCell)
            .craftedSecureStyle(secureStyle)
            .craftedSearchStyle(searchStyle)
            .craftedMetrics(metrics)
            .craftedRules(preset == .reference ? [.regex(#"[A-Z]{2}-[0-9]{4}"#)] : [])
            .craftedTheme(theme)
            .craftedMessage(message.value)
            .craftedHelper(.verbatim(helper))
            .craftedLimit(limit == 0 ? .unlimited : .soft(limit))
            .modifier(Affixes(prefix: prefix, suffix: suffix))
            .environment(\.locale, Locale(identifier: language.rawValue))
            .environment(\.layoutDirection, rtl ? .rightToLeft : .leftToRight)
    }

    var expression: String {
        var lines = [
            isCode
                ? "CraftedTextField.\(preset.rawValue)(text: $draft, length: \(resolvedCodeLength))"
                : preset == .search ? "CraftedSearchBar(text: $draft, onSubmit: { _ in })" : preset.expression,
            ".craftedStyle(.\(style.rawValue))", ".craftedSize(.\(size.rawValue))",
            ".craftedMotion(.\(motion.rawValue))", ".craftedValidation(.\(validation.rawValue))",
            ".craftedHaptics(.\(haptics.rawValue))", ".craftedClear(.\(clear.rawValue))",
            ".craftedUndo(\(undo))", ".craftedRequired(\(required))",
            ".craftedHelper(.verbatim(\(Self.literal(helper))))", ".craftedMessage(\(message.source))",
        ]
        if title != .automatic { lines.append(".craftedTitle(.\(title.rawValue))") }
        if isCode && codeWave { lines.append(".craftedCodeWave()") }
        if preset == .pin {
            lines.append(".craftedPINMask(size: .\(maskSize.rawValue), symbol: .\(maskSymbol.rawValue))")
        }
        if markerTint != .standard { lines.append(".craftedRequiredMarkerColor(.\(markerTint.rawValue))") }
        if clearStyle != .automatic { lines.append(".craftedClearStyle(.\(clearStyle.rawValue))") }
        if completionEnabled && (isCode || isSecure) {
            lines.append(
                ".craftedCompletionAnimation(.\(completion.rawValue), duration: \(completionDuration), stagger: \(completionStagger))"
            )
        }
        if isCode && codeCell != .automatic { lines.append(".craftedCodeCellStyle(.\(codeCell.rawValue))") }
        if (preset == .password || preset == .newPassword) && secureStyle != .automatic {
            lines.append(".craftedSecureStyle(.\(secureStyle.rawValue))")
        }
        if preset == .search && searchStyle != .automatic {
            lines.append(".craftedSearchStyle(.\(searchStyle.rawValue))")
        }
        if radius != nil || stroke != nil {
            let parameters = [radius.map { "radius: \($0)" }, stroke.map { "stroke: \($0)" }].compactMap { $0 }
            lines.append(".craftedMetrics(.init(\(parameters.joined(separator: ", "))))")
        }
        if limit > 0 { lines.append(".craftedLimit(.soft(\(limit)))") }
        if !prefix.isEmpty { lines.append(".craftedLeading(\(Self.literal(prefix)))") }
        if !suffix.isEmpty { lines.append(".craftedTrailing(\(Self.literal(suffix)))") }
        if accent != .standard {
            lines.append(
                ".craftedTheme({ var theme = CraftedTheme()\n    theme.light.accent = .\(accent.rawValue)\n    theme.dark.accent = .\(accent.rawValue)\n    return theme }())"
            )
        }
        lines.append(".environment(\\.locale, Locale(identifier: \"\(language.rawValue)\"))")
        lines.append(".environment(\\.layoutDirection, \(rtl ? ".rightToLeft" : ".leftToRight"))")
        if appearance != .system { lines.append(".environment(\\.colorScheme, .\(appearance.rawValue))") }
        return lines.joined(separator: "\n    ")
    }
    /// Use a fixed, safe identifier. No user input influences names or declarations.
    func source(full: Bool = true, index: Int = 0) -> String {
        guard full else { return expression }
        return Self.wrap(expression, index: index)
    }
    static func wrap(_ expression: String, index: Int) -> String {
        """
        import SwiftUI
        import CraftedTextField

        struct FieldExample\(max(0,index)): View {
            @State private var draft = ""
            \(expression.contains("$tags") ? "@State private var tags = [String]()" : "")
            \(expression.contains("$document") ? "@State private var document = NSAttributedString(string: \"\")" : "")
            var body: some View {
                \(expression.replacingOccurrences(of:"\n",with:"\n        "))
            }
        }
        """
    }
}
private struct Affixes: ViewModifier {
    let prefix: String
    let suffix: String
    func body(content: Content) -> some View {
        content.transformAffixes(prefix: prefix, suffix: suffix)
    }
}
extension View {
    @ViewBuilder fileprivate func transformAffixes(prefix: String, suffix: String) -> some View {
        if prefix.isEmpty && suffix.isEmpty {
            self
        } else if prefix.isEmpty {
            craftedTrailing(suffix)
        } else if suffix.isEmpty {
            craftedLeading(prefix)
        } else {
            craftedLeading(prefix).craftedTrailing(suffix)
        }
    }
}

/// Showcase-only discovery metadata. The package keeps stable style identifiers, not gallery labels.
enum StyleFamily: String, CaseIterable, Identifiable {
    case standard = "Standard"
    case border = "Border"
    case capsule = "Capsule"
    case icon = "Icon"
    case edgeAccent = "Edge accent"
    case divided = "Divided"
    case brackets = "Brackets"
    case underline = "Underline"
    case floatingLabel = "Floating label"
    case edgeLabel = "Edge label"
    case fixedLabel = "Fixed label"
    case depth = "Depth"
    case surface = "Surface"
    case trace = "Trace"
    case search = "Search"
    case terminal = "Terminal"

    var id: Self { self }
    var variants: [CraftedStyle] {
        switch self {
        case .standard: [.adaptive, .outline, .filled, .monochrome, .square]
        case .border: [.dashed, .dotted, .gradient, .frame]
        case .capsule: [.capsule, .pillIcon]
        case .icon: [.tile, .orbit]
        case .edgeAccent: [.rail, .ribbon, .cornerFold]
        case .divided: [.split, .ticket]
        case .brackets: [.brackets]
        case .underline: [.underline, .centerUnderline, .splitUnderline, .plain, .doubleLine, .ledger]
        case .floatingLabel: [.floating, .slideUp, .shrinkUp]
        case .edgeLabel: [.notched, .badge, .floatingEdge]
        case .fixedLabel: [.stacked, .inline, .banner]
        case .depth: [.elevated, .inset, .offset]
        case .surface: [.soft, .material, .spotlight, .focusSweep]
        case .trace: [.trace, .splitTrace, .gradientTrace, .cornerTrace]
        case .search: [.searchBar, .searchGlow]
        case .terminal: [.terminal]
        }
    }
    var first: CraftedStyle { variants[0] }
    static func containing(_ style: CraftedStyle) -> Self {
        allCases.first { $0.variants.contains(style) } ?? .standard
    }
    static let aliases: [String: CraftedStyle] = [
        "native": .plain, "outlined": .outline, "underlined": .underline, "floatingOutline": .notched,
        "rounded": .pillIcon, "minimal": .monochrome, "glass": .material, "liquidGlass": .spotlight,
        "gradientBorder": .ribbon, "softInset": .soft, "doubleBorder": .doubleLine, "card": .banner,
        "compact": .ledger, "search": .searchBar, "boxed": .offset, "segmented": .frame,
        "animatedBorder": .cornerFold, "glow": .badge, "bottomHighlight": .square, "custom": .terminal,
    ]
    private static let keywords: [CraftedStyle: [String]] = [
        .floating: ["placeholder", "focus label"], .slideUp: ["placeholder", "slide label"],
        .shrinkUp: ["placeholder", "shrink label"], .floatingEdge: ["floating border", "moving edge label"],
        .underline: ["from leading"],
        .centerUnderline: ["from center"], .splitUnderline: ["two strokes", "from both ends"],
        .trace: ["animated border", "traveling border"], .splitTrace: ["two strokes", "animated border"],
        .gradientTrace: ["animated border", "gradient travel"],
        .cornerTrace: ["animated border", "four corners"],
        .searchGlow: ["search animation", "glowing lens"], .focusSweep: ["moving fill", "tint sweep"],
    ]
    private static func normalized(_ string: String) -> String {
        String(string.lowercased().filter { $0.isLetter || $0.isNumber })
    }
    func matches(_ query: String) -> [CraftedStyle] {
        let search = Self.normalized(query)
        guard !search.isEmpty else { return variants }
        if Self.normalized(rawValue) == search { return variants }
        let exact = variants.filter { Self.normalized($0.rawValue) == search }
        if !exact.isEmpty { return exact }
        let matches = variants.filter { style in
            let terms =
                [style.rawValue, style.displayName]
                + Self.aliases.filter { $0.value == style }.map(\.key)
                + (Self.keywords[style] ?? [])
            return terms.contains { Self.normalized($0).contains(search) }
        }
        if !matches.isEmpty { return matches }
        return Self.normalized(rawValue).contains(search) ? variants : []
    }
}

extension CraftedStyle {
    var displayName: String {
        rawValue.reduce(into: "") { result, character in
            if character.isUppercase { result.append(" ") }
            result.append(character)
        }.capitalized
    }
}
