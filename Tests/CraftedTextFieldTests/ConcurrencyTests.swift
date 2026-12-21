import Synchronization
import XCTest

@testable import CraftedTextField

final class ConcurrencyTests: XCTestCase {
    @MainActor func testDebounceBypassAndProgressAfterDelay() async {
        let gate = Gate()
        let progress = Gate()
        let delays = Mutex<[Duration]>([])
        let engine = ValidationEngine(
            timing: Timing(sleep: { duration in
                delays.withLock { $0.append(duration) }
                await progress.wait()
            }))
        let result = engine.start(
            "a",
            rules: RuleSet(rules: [
                .async("local") { _ in
                    await gate.wait()
                    return nil
                }
            ]))
        await gate.started()
        await progress.started()
        XCTAssertEqual(engine.status, .neutral)
        XCTAssertEqual(delays.withLock { $0 }, [.milliseconds(150)])
        await progress.release()
        for _ in 0..<100 where engine.status != .checking { await Task.yield() }
        XCTAssertEqual(engine.status, .checking)
        await gate.release()
        _ = await result.value
        XCTAssertEqual(engine.status, .valid)
    }

    @MainActor func testConfirmationAndRetry() async {
        let engine = ValidationEngine()
        let reference = "same"
        let unchanged = RuleSet(rules: [.equals(reference)])
        let changed = RuleSet(rules: [.equals("different")])
        XCTAssertNotEqual(unchanged.dependencies, changed.dependencies)
        _ = await engine.start(reference, rules: unchanged).value
        XCTAssertEqual(engine.status, .valid)
        _ = await engine.start(reference, rules: changed).value
        XCTAssertTrue(engine.status.blocking)
        _ = await engine.start("a", rules: .init(rules: [.async("test") { _ in throw URLError(.timedOut) }]))
            .value
        XCTAssertEqual(engine.status.message, .package("unavailable"))
        _ = await engine.start("a", rules: .init(rules: [.async("test") { _ in nil }])).value
        XCTAssertEqual(engine.status, .valid)
    }

    @MainActor func testNoInputMetadataOrHistory() async {
        let marker = UUID().uuidString
        let undo = UndoBuffer()
        for kind: Preset in [.password, .newPassword, .confirm(marker), .otp(6, false), .otp(4, true)] {
            undo.store(marker, caret: 0, sensitive: kind.protected)
            XCTAssertNil(undo.take())
        }
        let event = CraftedEvent(id: "stable", kind: .edit, revision: 1)
        XCTAssertFalse(String(reflecting: event).contains(marker))
        XCTAssertEqual(Set(Mirror(reflecting: event).children.compactMap(\.label)), ["id", "kind", "revision"])
    }
}
