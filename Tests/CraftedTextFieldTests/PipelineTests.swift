import SwiftUI
import Synchronization
import XCTest

@testable import CraftedTextField

final class PipelineTests: XCTestCase, @unchecked Sendable {
    #if !os(tvOS) && !os(watchOS)
        func testEditorSelectionRejectsStaleBounds() {
            let original = "Lina"
            let stale = TextSelection(insertionPoint: original.endIndex)
            XCTAssertNil(EditorSelection.validated(stale, in: ""))
            XCTAssertNil(EditorSelection.range(stale, in: "Li"))
            XCTAssertEqual(EditorSelection.validated(stale, in: original), stale)

            let unicode = "A👩🏽‍💻B"
            let range = unicode.index(after: unicode.startIndex)..<unicode.index(before: unicode.endIndex)
            let selected = TextSelection(range: range)
            XCTAssertEqual(EditorSelection.range(selected, in: unicode).map { String(unicode[$0]) }, "👩🏽‍💻")
            XCTAssertNil(EditorSelection.validated(selected, in: "AB"))
            XCTAssertNotNil(EditorSelection.validated(TextSelection(insertionPoint: "".startIndex), in: ""))
        }
    #endif

    func testReplacements() {
        let result = Replacement.apply(old: "abcXY", proposed: "abc👍🏽👨‍👦zXY", limit: 7)
        XCTAssertEqual(result.value, "abc👍🏽👨‍👦XY")
        XCTAssertEqual(result.caret, 5)
        XCTAssertEqual(Replacement.apply(old: "", proposed: "e\u{301}x", limit: 1).value, "é")
        XCTAssertEqual(Replacement.apply(old: "1234", proposed: "134", limit: 2).value, "134")
        XCTAssertEqual(Replacement.apply(old: "1123", proposed: "11123", limit: 4, selection: 1..<1).caret, 1)
        XCTAssertEqual(Replacement.apply(old: "", proposed: "০১ ২৩-৪৫", limit: 6, digits: true).value, "012345")
        XCTAssertEqual(
            Replacement.apply(old: "1205", proposed: "12٣٤٥٦5", limit: 6, digits: true, selection: 2..<3).value,
            "123455")
    }

    func testAmounts() {
        let us = Locale(identifier: "en_US")
        let de = Locale(identifier: "de_DE")
        let bdt = CraftedAmount(currency: "BDT")
        XCTAssertTrue(bdt.valid)
        XCTAssertEqual(bdt.display("1234.5", from: us, in: us), "1,234.50")
        XCTAssertEqual(bdt.display("1234.5", from: us, in: de), "1.234,50")
        XCTAssertEqual(bdt.parse("১,২৩৪.৫০", locale: us), Decimal(string: "1234.5"))
        XCTAssertEqual(bdt.parse("123456789123456789.01", locale: us), Decimal(string: "123456789123456789.01"))
        for draft in [
            "", "-", "+", "-1", "123.", "1.234", "1..2", "1,,234", "1,23", "12,345,67", "9e4", "1.2,0",
        ] {
            XCTAssertNil(bdt.parse(draft, locale: us), draft)
            XCTAssertEqual(bdt.display(draft, from: us, in: us), draft)
        }
        XCTAssertFalse(CraftedAmount(currency: "ZZZ").valid)
        XCTAssertNil(CraftedAmount(currency: "JPY").parse("1.00", locale: us))
        XCTAssertEqual(
            CraftedAmount(currency: "KWD", minimum: -1).parse("-0.001", locale: us), Decimal(string: "-0.001"))
        XCTAssertNil(CraftedAmount(currency: "USD", maximum: 50).parse("51", locale: us))
    }

    func testDecimalDraftRoundTrip() {
        let amount = CraftedAmount(currency: "BDT", minimum: -10000)
        for id in ["ar_EG", "bn_BD", "en_US", "de_DE", "sv_SE"] {
            let locale = Locale(identifier: id)
            for value: Decimal in [-9999, -1, 0, 1234] {
                let draft = amount.draft(value, in: locale)
                XCTAssertEqual(amount.parse(draft, locale: locale), value, id)
                let formatted = amount.display(draft, from: locale, in: locale)
                XCTAssertEqual(amount.parse(formatted, locale: locale), value, id)
            }
        }
    }

    func testOrder() async throws {
        let calls = Mutex(0)
        let rules = RuleSet(rules: [
            .async("remote") { _ in
                calls.withLock { $0 += 1 }
                return nil
            },
            .custom("warn", severity: .warning) { _ in "One" },
            .email, .custom("second", severity: .warning) { _ in "Two" },
        ])
        let blank = try await rules.evaluate("  ")
        XCTAssertEqual(blank, .neutral)
        let local = try await rules.evaluate("bad")
        XCTAssertTrue(local.blocking)
        XCTAssertEqual(calls.withLock { $0 }, 0)
        let good = try await rules.evaluate("a@b.co")
        XCTAssertEqual(good, .issue(.init(id: "warn", severity: .warning, message: "One")))
        XCTAssertEqual(calls.withLock { $0 }, 1)
        let secret = try await RuleSet(required: true, password: true).evaluate(" ")
        XCTAssertEqual(secret, .valid)
        let required = try await RuleSet(rules: [.email, .required]).evaluate(" ")
        XCTAssertEqual(required.message, .package("required"))
    }

    func testRules() async throws {
        let cases: [(CraftedRule, String, Bool)] = [
            (.minimum(2), "👩🏽‍💻", false), (.maximum(1), "👩🏽‍💻", true), (.length(2...4), "abcd", true),
            (.exact(2), "م۷", true), (.digits(), "০١۲", true), (.digits(ascii: true), "৫", false),
            (.alphanumeric, "A৬", true), (.alphanumeric, "★", false), (.phone, "+880 (123) 45-678", true),
            (.phone, "++99999999", false), (.url, "ftp://a.co", false), (.url, "https://a.co/a", true),
            (.numeric(0...2, locale: Locale(identifier: "en_US")), "1.2", true), (.equals("x"), "X", false),
            (.regex("a|ab"), "ab", true), (.regex("("), "", false), (.regex("xy"), "xyz", false),
            (.regex("xy", mode: .contains), "xyz", true), (.password(), "a", false), (.maximum(0), "", false),
        ]
        for (rule, value, ok) in cases {
            let result = try await RuleSet(rules: [rule]).evaluate(value)
            XCTAssertEqual(!result.blocking, ok, rule.id)
        }
    }

    @MainActor func testStaleResultAndDispose() async {
        let engine = ValidationEngine()
        let gate = Gate()
        var results: [CraftedStatus] = []
        let old = engine.start(
            "a",
            rules: RuleSet(rules: [
                .async("slow") { _ in
                    await gate.wait()
                    return "obsolete"
                }
            ])
        ) { results.append($0) }
        await gate.started()
        engine.start("b", rules: RuleSet()) { results.append($0) }
        let fresh = engine.start("a", rules: RuleSet()) { results.append($0) }
        await gate.release()
        let accepted = await fresh.value
        let rejected = await old.value
        XCTAssertTrue(accepted)
        XCTAssertFalse(rejected)
        XCTAssertEqual(results, [.valid])
        engine.cancel()
        XCTAssertEqual(engine.status, .neutral)
    }
    @MainActor func testClock() async throws {
        let time = Mutex(Duration.zero)
        let timing = Timing(sleep: { d in time.withLock { $0 += d } }, now: { time.withLock { $0 } })
        let undo = UndoBuffer(timing: timing)
        undo.store("text", caret: 4, sensitive: false)
        time.withLock { $0 = .seconds(5) }
        XCTAssertNil(undo.take())
        undo.store("text", caret: 4, sensitive: false)
        undo.discard()
        XCTAssertNil(undo.take())
        let delays = Mutex<[Duration]>([])
        let clock = Timing(sleep: { d in delays.withLock { $0.append(d) } })
        let rules = RuleSet(rules: [.async("offline") { _ in throw URLError(.notConnectedToInternet) }])
        let result = try await rules.evaluate("name", debounce: true, timing: clock)
        XCTAssertEqual(result.message, .package("unavailable"))
        XCTAssertEqual(delays.withLock { $0 }, [.milliseconds(350)])
    }
}
actor Gate {
    var continuation: CheckedContinuation<Void, Never>?
    func wait() async { await withCheckedContinuation { continuation = $0 } }
    func started() async { while continuation == nil { await Task.yield() } }
    func release() {
        continuation?.resume()
        continuation = nil
    }
}
