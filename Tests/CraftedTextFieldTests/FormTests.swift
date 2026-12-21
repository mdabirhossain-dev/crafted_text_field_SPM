import SwiftUI
import XCTest

@testable import CraftedTextField

final class FormTests: XCTestCase {
    @MainActor private func item(_ id: String = "a", order: Int? = nil, gate: Gate? = nil)
        -> CraftedFormControl.Member
    {
        .init(
            token: UUID(), id: id, order: order,
            start: {
                Task {
                    if let gate { await gate.wait() }
                    return true
                }
            },
            focus: { _ in }, issue: { nil }, reset: { _ in }, cancel: {})
    }
    @MainActor func testRaceAndDuplicate() async {
        let form = CraftedFormControl()
        let gate = Gate()
        let member = item(gate: gate)
        var count = 0
        form.register(member)
        let first = Task { await form.perform { count += 1 } }
        await gate.started()
        let second = await form.perform { count += 1 }
        XCTAssertFalse(second)
        await gate.release()
        let ok = await first.value
        XCTAssertTrue(ok)
        XCTAssertEqual(count, 1)
        let duplicate = item()
        form.register(duplicate)
        XCTAssertTrue(form.hasDuplicateIDs)
        let blocked = await form.submit()
        XCTAssertFalse(blocked)
        form.remove(duplicate.token)
        XCTAssertFalse(form.hasDuplicateIDs)
    }
    @MainActor func testMutationWhileWaiting() async {
        for change in 0...3 {
            let form = CraftedFormControl()
            let gate = Gate()
            let a = item(gate: gate)
            let b = item("b")
            form.register(a)
            form.register(b)
            let attempt = Task { await form.perform { XCTFail("stale action") } }
            await gate.started()
            switch change {
            case 0: form.remove(a.token)
            case 1: form.register(item("c"))
            case 2: form.sequence = [b.token, a.token]
            default: form.invalidate()
            }
            await gate.release()
            let accepted = await attempt.value
            XCTAssertFalse(accepted)
            XCTAssertFalse(form.isSubmitting)
        }
    }
    @MainActor func testOrderAndExternalRevisions() async {
        let form = CraftedFormController()
        let a = item("first", order: 0)
        var b = item("second", order: 1)
        var error: CraftedText?
        b.external = { error = $0 }
        b.revision = { 7 }
        form.register(b)
        form.register(a)
        XCTAssertEqual(form.ordered.map(\.id), ["first", "second"])
        XCTAssertFalse(form.setError("stale", for: "second", revision: 6))
        XCTAssertNil(error)
        XCTAssertTrue(form.setError("current", for: "second", revision: 7))
        XCTAssertEqual(error, "current")
        XCTAssertTrue(form.setError(nil, for: "second", revision: 7))
        XCTAssertNil(error)
        form.remove(b.token)
        XCTAssertNil(form.revision(for: "second"))
    }
    @MainActor func testRunnerRemoval() async {
        let gate = Gate()
        var engine: ValidationEngine? = ValidationEngine()
        weak var weakEngine = engine
        defer { weakEngine = nil }
        let job = engine?.start(
            "test",
            rules: RuleSet(rules: [
                .async("slow") { _ in
                    await gate.wait()
                    return nil
                }
            ])
        ) { _ in XCTFail("old result") }
        await gate.started()
        engine = nil
        XCTAssertNil(weakEngine)
        await gate.release()
        _ = await job?.value
    }
    @MainActor func testResetPending() async {
        let gate = Gate()
        let engine = ValidationEngine()
        let job = engine.start(
            "test",
            rules: RuleSet(rules: [
                .async("slow") { _ in
                    await gate.wait()
                    return nil
                }
            ])
        ) { _ in XCTFail("reset result") }
        await gate.started()
        engine.cancel()
        await gate.release()
        _ = await job.value
        XCTAssertEqual(engine.status, .neutral)
    }
    func testTokensAndInheritance() {
        XCTAssertEqual(Set(CraftedStyle.allCases).count, 48)
        XCTAssertEqual(CraftedStyle.adaptive.resolved(for: .email), .floatingOutline)
        XCTAssertEqual(CraftedSize.regular.dimensions.height, 56)
        var scope = CraftedConfiguration(style: .rail, size: .compact, validation: .onSubmit)
        scope.merge(.init(style: .tile, clear: .never))
        XCTAssertEqual(scope.style, .tile)
        XCTAssertEqual(scope.size, .compact)
        XCTAssertEqual(scope.validation, .onSubmit)
        XCTAssertEqual(scope.clear, .never)
        scope.prompt = .some(nil)
        let resolved: CraftedText? = scope.prompt ?? CraftedText.verbatim("host")
        XCTAssertNil(resolved)
        XCTAssertNil(CraftedMotion.spring.animation(reduced: true))
        XCTAssertNil(CraftedMotion.none.animation(reduced: false))
    }
    func testPulseDeduplication() {
        var pulse = Pulse()
        let gesture = UUID()
        XCTAssertFalse(pulse.fire(.error, mode: .off))
        XCTAssertFalse(pulse.fire(.cleared, mode: .validation))
        XCTAssertTrue(pulse.fire(.error, mode: .validation, gesture: gesture, now: .zero))
        XCTAssertFalse(pulse.fire(.success, mode: .validation, gesture: gesture, now: .milliseconds(10)))
        XCTAssertFalse(pulse.fire(.error, mode: .validation, now: .milliseconds(299)))
        XCTAssertTrue(pulse.fire(.error, mode: .validation, now: .milliseconds(300)))
        XCTAssertEqual(pulse.serial, 2)
    }
    func testTranslations() {
        XCTAssertEqual(CraftedText.package("email.title").resolve(Locale(identifier: "bn_BD")), "ইমেইল ঠিকানা")
        XCTAssertEqual(CraftedText.package("action.undo").resolve(Locale(identifier: "ar")), "تراجع")
        XCTAssertEqual(CraftedText.package("action.undo").resolve(Locale(identifier: "de_DE")), "Undo")
        XCTAssertEqual(
            Strings.errors(2, locale: Locale(identifier: "ar")).resolve(Locale(identifier: "ar")), "خطآن")
        XCTAssertEqual(
            Set(Strings.tables["ar"]?.keys.map { $0 } ?? []), Set(Strings.tables["en"]?.keys.map { $0 } ?? []))
        XCTAssertEqual(Strings.tables["bn"]?.count, Strings.tables["en"]?.count)
    }
}
