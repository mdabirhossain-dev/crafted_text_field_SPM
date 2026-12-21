import Foundation
import XCTest

@testable import CraftedTextField

final class RuleTests: XCTestCase {
    func testEmptyAndUnicodeNames() {
        XCTAssertNotNil(FieldRule.name.error(for: "  "))
        XCTAssertNil(FieldRule.name.error(for: "মায়া"))
        XCTAssertNil(FieldRule.none.error(for: ""))
    }

    func testEmail() {
        XCTAssertNil(FieldRule.email.error(for: "hello+tag@example.com"))
        for bad in ["invalid@", "@example.com", "hi a@example.com", "hi@example"] {
            XCTAssertNotNil(FieldRule.email.error(for: bad))
        }
    }

    func testPassword() {
        XCTAssertNotNil(FieldRule.password.error(for: "short"))
        XCTAssertNotNil(FieldRule.password.error(for: "Lowercase"))
        XCTAssertNil(FieldRule.password.error(for: "DemoOnly42"))
        XCTAssertNotNil(FieldRule.confirmation("DemoOnly42").error(for: "demoOnly42"))
    }

    func testOTPKeepsInitialZero() {
        XCTAssertNil(FieldRule.otp(6).error(for: "012345"))
        XCTAssertNotNil(FieldRule.otp(6).error(for: "12345x"))
        XCTAssertNotNil(FieldRule.otp(4).error(for: "12345"))
    }

    func testAmounts() {
        let rule = FieldRule.amount(currency: "USD")
        XCTAssertNil(rule.error(for: "1500.45"))
        for bad in ["0", ".00", "1.000", "-2", "5.", "1.00x"] {
            XCTAssertNotNil(rule.error(for: bad))
        }
        XCTAssertEqual(rule.display("1500.45", locale: Locale(identifier: "en_US")), "$1,500.45")
    }

    func testPhone() {
        let phone = FieldRule.phone(prefix: "+880", digits: 10)
        XCTAssertEqual(phone.display("1712345678", locale: .current), "1712 345 678")
        XCTAssertNotNil(phone.error(for: "+8801712345678"))
    }

    func testRegex() {
        XCTAssertNil(FieldRule.pattern("[A-Z]{2}-[0-9]{4}").error(for: "AB-1234"))
        XCTAssertNotNil(FieldRule.pattern("[A-Z]{2}-[0-9]{4}").error(for: "AB-12345"))
        XCTAssertEqual(FieldRule.pattern("(").error(for: "AB-1234"), "Check the regular expression.")
    }

    func testGraphemes() {
        XCTAssertNil(FieldRule.notes(limit: 1).error(for: "👩🏽‍💻"))
        XCTAssertNotNil(FieldRule.notes(limit: 1).error(for: "👩🏽‍💻!"))
    }

    func testUsername() {
        XCTAssertNotNil(FieldRule.username.error(for: "1first"))
        XCTAssertNil(FieldRule.username.error(for: "abc_123"))
    }
}
