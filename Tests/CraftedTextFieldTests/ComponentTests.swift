import Foundation
import SwiftUI
import XCTest

@testable import CraftedTextField

#if os(macOS)
    import AppKit
#endif

final class ComponentTests: XCTestCase {
    func testTokenCommitTrimsDeduplicatesAndKeepsOverflow() {
        let result = TokenPolicy.commit(
            " swift, বাংলা\nUI, UX", to: ["Swift"], maximum: 3, allowsDuplicates: false)
        XCTAssertEqual(result.tokens, ["Swift", "বাংলা", "UI"])
        XCTAssertEqual(result.remainder, "UX")
    }

    func testTokenDuplicatesAndEmptyInput() {
        XCTAssertEqual(TokenPolicy.parts(" \n,, \r "), [])
        let result = TokenPolicy.commit("A, a", to: [], maximum: nil, allowsDuplicates: true)
        XCTAssertEqual(result.tokens, ["A", "a"])
        XCTAssertEqual(result.remainder, "")
        XCTAssertEqual(TokenPolicy.commit("A", to: [], maximum: 0, allowsDuplicates: false).remainder, "A")
    }

    func testSuggestionsPrefixContainsAndLimit() {
        let options = ["Dhaka", "Old Dhaka", "Dhaka", "Chattogram", "Dharamshala", ""]
        let locale = Locale(identifier: "en")
        XCTAssertEqual(
            SuggestionPolicy.matches(" dh ", options: options, mode: .prefix, limit: 5, locale: locale),
            ["Dhaka", "Dharamshala"])
        XCTAssertEqual(
            SuggestionPolicy.matches("dh", options: options, mode: .contains, limit: 2, locale: locale),
            ["Dhaka", "Old Dhaka"])
        XCTAssertEqual(
            SuggestionPolicy.matches("", options: options, mode: .prefix, limit: 1, locale: locale), ["Dhaka"])
        XCTAssertEqual(
            SuggestionPolicy.matches("", options: options, mode: .contains, limit: 0, locale: locale), [])
        XCTAssertEqual(
            SuggestionPolicy.matches("cafe", options: ["Café"], mode: .contains, limit: 3, locale: locale),
            ["Café"])
    }

    func testSegmentStylesAndSparseConfiguration() {
        let styles = Set(CraftedCodeCellStyle.allCases.map(\.rawValue))
        XCTAssertEqual(styles.count, CraftedCodeCellStyle.allCases.count)
        XCTAssertTrue(
            Set([
                "automatic", "outline", "underline", "capsule", "square", "connected", "minimal", "native",
                "trace", "splitTrace", "gradientTrace", "cornerTrace", "grouped", "focusSweep", "inset",
            ]).isSubset(of: styles))
        var base = CraftedConfiguration(style: .trace)
        base.codeCellStyle = .outline
        var override = CraftedConfiguration()
        override.codeCellStyle = .connected
        base.merge(override)
        XCTAssertEqual(base.codeCellStyle, .connected)
        XCTAssertEqual(base.style, .trace)
        base.merge(CraftedConfiguration())
        XCTAssertEqual(base.codeCellStyle, .connected)
    }

    func testCategoryStylesMergeIndependently() {
        var base = CraftedConfiguration(style: .trace)
        base.secureStyle = .concealed
        base.searchStyle = .expandable
        base.comboStyle = .stacked
        base.richTextStyle = .banner
        var child = CraftedConfiguration(style: .tile)
        child.searchStyle = .split
        base.merge(child)
        XCTAssertEqual(base.style, .tile)
        XCTAssertEqual(base.secureStyle, .concealed)
        XCTAssertEqual(base.searchStyle, .split)
        XCTAssertEqual(base.comboStyle, .stacked)
        XCTAssertEqual(base.richTextStyle, .banner)
        XCTAssertFalse(CraftedSecureStyle.concealed.allowsReveal)
        XCTAssertTrue(CraftedSecureStyle.allCases.filter { $0 != .concealed }.allSatisfy(\.allowsReveal))
    }

    func testNationalPhoneEditingAcrossAllCountryGroupingBoundaries() {
        let countries = CraftedPhoneCountry.common
        XCTAssertEqual(Set(countries.map(\.region)).count, countries.count)
        for country in countries {
            var raw = ""
            // Synthetic digits, not a real number. Includes repeated digits and a grouping boundary.
            for digit in "0011234567890" {
                let proposed = country.formatted(raw) + String(digit)
                let next = NationalPhoneEdit.apply(
                    old: raw, proposed: proposed, country: country, countries: countries)
                XCTAssertEqual(next.digits, raw + String(digit), country.region)
                XCTAssertEqual(next.country, country)
                raw = next.digits
                XCTAssertEqual(Digits.convert(country.formatted(raw)), raw)
            }
            let cleared = NationalPhoneEdit.apply(
                old: raw, proposed: "", country: country, countries: countries)
            XCTAssertEqual(cleared.digits, "")
        }
    }

    func testPhonePasteCountrySwitchAndSeparatorBackspace() throws {
        let countries = CraftedPhoneCountry.common
        let bd = try XCTUnwrap(countries.first { $0.region == "BD" })
        let us = try XCTUnwrap(countries.first { $0.region == "US" })
        XCTAssertEqual(bd.flag, "🇧🇩")
        XCTAssertEqual(bd.formatted("01712345678"), "01712 345 678")
        let international = NationalPhoneEdit.apply(
            old: "", proposed: "+1 202 555 0100", country: bd, countries: countries)
        XCTAssertEqual(international.country, us)
        XCTAssertEqual(international.digits, "2025550100")
        let removed = NationalPhoneEdit.apply(old: "1234", proposed: "1234", country: us, countries: countries)
        XCTAssertEqual(removed.digits, "124")
        let unicode = NationalPhoneEdit.apply(old: "", proposed: "১২৩৪৫", country: bd, countries: countries)
        XCTAssertEqual(unicode.digits, "12345")
    }

    func testPhoneCaretOffsetsBelongToNewFormattedSnapshot() {
        let display = "123 456 7890"
        XCTAssertEqual(PhoneEditSnapshot.make(display: display, digitCaret: 0).caretUTF16, 0)
        XCTAssertEqual(PhoneEditSnapshot.make(display: display, digitCaret: 3).caretUTF16, 4)
        XCTAssertEqual(PhoneEditSnapshot.make(display: display, digitCaret: 6).caretUTF16, 8)
        XCTAssertEqual(PhoneEditSnapshot.make(display: display, digitCaret: 10).caretUTF16, display.utf16.count)
        XCTAssertEqual(PhoneEditSnapshot.make(display: "", digitCaret: 5).caretUTF16, 0)
    }

    func testMaskAndMarkerCustomizationMergeSparsely() {
        XCTAssertEqual(CraftedPINMaskSize.allCases.count, 3)
        XCTAssertEqual(CraftedPINMaskSymbol.allCases.count, 2)
        XCTAssertLessThan(CraftedPINMaskSize.small.diameter, CraftedPINMaskSize.medium.diameter)
        XCTAssertLessThan(CraftedPINMaskSize.medium.diameter, CraftedPINMaskSize.large.diameter)
        var base = CraftedConfiguration(style: .trace)
        base.pinMaskSize = .large
        base.pinMaskSymbol = .asterisk
        base.requiredMarkerColor = .orange
        var child = CraftedConfiguration(clear: .always)
        child.pinMaskSize = .small
        base.merge(child)
        XCTAssertEqual(base.pinMaskSize, .small)
        XCTAssertEqual(base.pinMaskSymbol, .asterisk)
        XCTAssertEqual(base.requiredMarkerColor, .orange)
        XCTAssertEqual(base.style, .trace)
        XCTAssertEqual(base.clear, .always)
    }

    #if os(macOS)
        @MainActor func testRichFormattingRetainsRunsAndTogglesSelection() {
            let font = NSFont.systemFont(ofSize: 14)
            let original = NSAttributedString(
                string: "A😀B", attributes: [.font: font, .foregroundColor: NSColor.red])
            let range = NSRange(location: 1, length: 2)
            let underlined = RichTextFormatting.apply(.underline, to: original, range: range, base: font)
            XCTAssertEqual(underlined.string, original.string)
            XCTAssertNil(underlined.attribute(.underlineStyle, at: 0, effectiveRange: nil))
            XCTAssertEqual(underlined.attribute(.underlineStyle, at: 1, effectiveRange: nil) as? Int, 1)
            XCTAssertEqual(underlined.attribute(.foregroundColor, at: 1, effectiveRange: nil) as? NSColor, .red)
            let restored = RichTextFormatting.apply(.underline, to: underlined, range: range, base: font)
            XCTAssertTrue(restored.isEqual(to: original))
            XCTAssertEqual(
                RichTextFormatting.range(NSRange(location: 100, length: 99), length: original.length),
                NSRange(location: original.length, length: 0))
        }
    #endif
}
