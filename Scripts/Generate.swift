import CraftedTextField
import SwiftUI

@main struct Generate {
    static func main() throws {
        let families = StyleFamily.allCases
        let variants = families.flatMap(\.variants)
        precondition(families.count == 16 && Set(families).count == 16)
        precondition(variants.count == 48 && Set(variants) == Set(CraftedStyle.allCases))
        precondition(families.allSatisfy { $0.variants.contains($0.first) })
        precondition(
            StyleFamily.aliases.count == 20
                && StyleFamily.aliases.allSatisfy {
                    CraftedStyle(rawValue: $0.key) == $0.value
                })
        precondition(StyleFamily.trace.matches("splitTrace") == [.splitTrace])
        precondition(StyleFamily.trace.matches("Trace") == [.trace, .splitTrace, .gradientTrace, .cornerTrace])
        precondition(StyleFamily.edgeLabel.matches("floatingOutline") == [.notched])
        precondition(StyleFamily.edgeLabel.matches("floatingEdge") == [.floatingEdge])
        precondition(StyleFamily.trace.matches("animated border").count == 4)
        precondition(StyleFamily.edgeAccent.matches("animated border") == [.cornerFold])
        var examples = CraftedStyle.allCases.map { Studio(style: $0).expression }
        examples += [
            Studio(preset: .name, style: .splitTrace, title: .shrinkUp, radius: 18, stroke: 1.25).expression,
            Studio(preset: .name, style: .trace, title: .floating).expression,
            Studio(preset: .name, style: .outline, title: .floatingEdge).expression,
            Studio(style: .outline, title: .slideUp, radius: 0, stroke: 2).expression,
            Studio(preset: .email, style: .centerUnderline, title: .slideUp).expression,
            Studio(preset: .otp, style: .splitTrace, codeWave: true, validation: .onChange).expression,
        ]
        for preset in [ExamplePreset.otp, .pin] {
            for cell in CraftedCodeCellStyle.allCases {
                examples.append(
                    Studio(preset: preset, style: .outline, codeCell: cell, codeLength: 5).expression)
            }
        }
        for size in CraftedPINMaskSize.allCases {
            for symbol in CraftedPINMaskSymbol.allCases {
                examples.append(
                    "CraftedTextField.pin(text: $draft).craftedPINMask(size: .\(size.rawValue), symbol: .\(symbol.rawValue))"
                )
            }
        }
        for style in CraftedClearStyle.allCases {
            examples.append("CraftedTextField.email(text: $draft).craftedClearStyle(.\(style.rawValue))")
        }
        for animation in CraftedCompletionAnimation.allCases {
            examples.append(
                "CraftedTextField.otp(text: $draft).craftedCompletionAnimation(.\(animation.rawValue), duration: 0.3, stagger: 0.04)"
            )
        }
        for mode in CraftedComboDropdown.allCases {
            examples.append(
                "CraftedComboBox(\"City\", text: $draft, options: [\"Dhaka\"]).craftedComboDropdown(.\(mode.rawValue)).craftedFloatingDropdownLayer()"
            )
        }
        examples.append(
            "CraftedTextField.email(text: $draft).craftedRequired().craftedRequiredMarkerColor(.orange)")
        for secure in CraftedSecureStyle.allCases {
            examples.append(Studio(preset: .password, style: .outline, secureStyle: secure).expression)
        }
        for search in CraftedSearchStyle.allCases {
            examples.append(Studio(preset: .search, style: .outline, searchStyle: search).expression)
        }
        for chip in CraftedChipStyle.allCases {
            examples.append(
                "CraftedTokenInput(\"Tags\", tokens: $tags, chipStyle: .\(chip.rawValue)).craftedStyle(.tile)")
        }
        for combo in CraftedComboStyle.allCases {
            examples.append(
                "CraftedComboBox(\"City\", text: $draft, options: [\"Dhaka\"]).craftedComboStyle(.\(combo.rawValue))"
            )
        }
        for rich in CraftedRichTextStyle.allCases {
            examples.append(
                "CraftedRichTextEditor(\"Notes\", text: $document).craftedRichTextStyle(.\(rich.rawValue))")
        }
        examples += ExamplePreset.allCases.map { $0.expression }
        let email = ExamplePreset.email.expression
        examples += ValidationTrigger.allCases.map { email + ".craftedValidation(.\($0.rawValue))" }
        examples.append(
            email
                + #".craftedRules([.async(id: "local") { _ in try Task.checkCancellation(); return .valid }])"#)
        for language in Language.allCases {
            for scheme in [Appearance.light, .dark] {
                examples.append(Studio(appearance: scheme, language: language, rtl: language == .ar).expression)
            }
        }
        examples += [
            #".craftedLeading { Image(systemName:"at") }"#,
            #".craftedTrailing { Button("Help") {} }"#,
            ".craftedTheme(CraftedTheme())",
            ".craftedLeading { ProgressView() }",
            ".craftedMetrics(.init(radius:22,stroke:2))",
            ".craftedConfiguration(.init(style:.orbit,clear:.never))",
        ].map { email + $0 }
        for index in [ExamplePreset.email, .password, .amount, .multiline] {
            examples.append(
                "CraftedForm {\n    \(index.expression).craftedRequired()\n    CraftedSubmitButton(\"Continue\") {}\n}"
            )
        }
        let unusual = Studio(
            message: .error, accent: .teal, limit: 42, prefix: "\\(attack())\n\"x", suffix: "\\",
            helper: "line\t1\rline 2"
        ).expression
        examples.append(unusual)
        guard Set(examples).count == examples.count, examples.count >= 85 else {
            throw CocoaError(.validationMissingMandatoryProperty)
        }
        let destination = URL(fileURLWithPath: CommandLine.arguments[1])
        let body = examples.enumerated().map { Studio.wrap($0.element, index: $0.offset) }.joined(
            separator: "\n\n")
        let normalized = body.components(separatedBy: "\n").map { line in
            line.trimmingCharacters(in: .whitespaces).isEmpty ? "" : line
        }.joined(separator: "\n")
        try normalized.write(to: destination, atomically: true, encoding: .utf8)
        print("Generated \(examples.count) distinct SwiftUI views")
    }
}
