import CraftedTextField
import SwiftUI
import XCTest

final class ClientTests: XCTestCase {
    func testSavedStyleAndMotionIdentifiers() {
        let legacy: [String: CraftedStyle] = [
            "native": .plain,
            "outlined": .outline,
            "underlined": .underline,
            "floatingOutline": .notched,
            "rounded": .pillIcon,
            "minimal": .monochrome,
            "glass": .material,
            "liquidGlass": .spotlight,
            "gradientBorder": .ribbon,
            "softInset": .soft,
            "doubleBorder": .doubleLine,
            "card": .banner,
            "compact": .ledger,
            "search": .searchBar,
            "boxed": .offset,
            "segmented": .frame,
            "animatedBorder": .cornerFold,
            "glow": .badge,
            "bottomHighlight": .square,
            "custom": .terminal,
        ]
        for (old, current) in legacy { XCTAssertEqual(CraftedStyle(rawValue: old), current) }
        for style in CraftedStyle.allCases { XCTAssertEqual(CraftedStyle(rawValue: style.rawValue), style) }
        XCTAssertNil(CraftedStyle(rawValue: "unknown"))
        XCTAssertEqual(CraftedMotion(rawValue: "off"), CraftedMotion.none)
        for motion in CraftedMotion.allCases {
            XCTAssertEqual(CraftedMotion(rawValue: motion.rawValue), motion)
        }
    }

    @MainActor func testStandaloneEmail() async {
        _ = CraftedTextField.email(text: .constant(""))
    }
}
