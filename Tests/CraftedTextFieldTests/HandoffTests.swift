import Synchronization
import XCTest

@testable import CraftedTextField

final class HandoffTests: XCTestCase {
    /// Run the complete machine-readable contract through the actual package.
    @MainActor func testAllHandoffCases() async throws {
        let url = try XCTUnwrap(Bundle.module.url(forResource: "Cases", withExtension: "json"))
        let data = try Data(contentsOf: url)
        let cases = try XCTUnwrap(JSONSerialization.jsonObject(with: data) as? [[String: Any]])
        XCTAssertEqual(cases.count, 34)
        for item in cases {
            let id = try XCTUnwrap(item["id"] as? String)
            let op = try XCTUnwrap(item["operation"] as? String)
            let input = try XCTUnwrap(item["input"] as? [String: Any])
            let expected = try XCTUnwrap(item["expected"] as? NSObject)
            let text = input["text"] as? String ?? ""
            func int(_ key: String) throws -> Int { try XCTUnwrap(input[key] as? Int) }
            func string(_ key: String) throws -> String { try XCTUnwrap(input[key] as? String) }
            func list(_ key: String) throws -> [String] { try XCTUnwrap(input[key] as? [String]) }
            var actual: NSObject
            switch op {
            case "required", "optionalEmail", "email", "phone", "regex", "softLimit":
                let rule: CraftedRule
                switch op {
                case "required": rule = .required
                case "phone": rule = .phone
                case "regex": rule = .regex(try string("pattern"))
                case "softLimit": rule = .maximum(try int("limit"))
                default: rule = .email
                }
                let result = try await RuleSet(rules: [rule]).evaluate(text)
                let state =
                    result.message == .package("configuration")
                    ? "configurationError"
                    : result.blocking ? "invalid" : result == .neutral ? "neutral" : "valid"
                if op == "softLimit" {
                    actual = ["state": state, "text": text] as NSDictionary
                } else {
                    actual = state as NSString
                }
            case "otp":
                actual =
                    Replacement.apply(old: "", proposed: text, limit: try int("length"), digits: true).value
                    as NSString
            case "graphemeCount":
                actual = NSNumber(value: Replacement.apply(old: "", proposed: text, limit: nil).caret)
            case "hardInsert":
                let old = try string("old")
                let range = try XCTUnwrap(input["range"] as? [Int])
                let draft = String(old.prefix(range[0])) + (try string("replacement")) + old.dropFirst(range[1])
                actual =
                    Replacement.apply(
                        old: old, proposed: draft, limit: try int("limit"), selection: range[0]..<range[1]
                    ).value as NSString
            case "amount":
                let locale = Locale(identifier: try string("locale"))
                let policy = CraftedAmount(currency: try string("currency"))
                if let parsed = policy.parse(text, locale: locale) {
                    actual =
                        [
                            "decimal": NSDecimalNumber(decimal: parsed).stringValue,
                            "display": policy.display(text, from: locale, in: locale),
                        ] as NSDictionary
                } else {
                    actual = "invalid" as NSString
                }
            case "undo":
                let time = Mutex(Duration.zero)
                let buffer = UndoBuffer(timing: Timing(now: { time.withLock { $0 } }))
                buffer.store("fixture", caret: 7, sensitive: try XCTUnwrap(input["sensitive"] as? Bool))
                if input["edited"] as? Bool == true { buffer.discard() }
                let elapsed = try int("elapsedMs")
                time.withLock { $0 = .milliseconds(elapsed) }
                actual = NSNumber(value: buffer.take() != nil)
            case "async":
                let engine = ValidationEngine()
                var gates: [Gate] = []
                var jobs: [Task<Bool, Never>] = []
                var accepted: [Int] = []
                for (index, edit) in try list("edits").enumerated() {
                    let gate = Gate()
                    gates.append(gate)
                    let rules = RuleSet(rules: [
                        .async("gate") { _ in
                            await gate.wait()
                            return nil
                        }
                    ])
                    jobs.append(engine.start(edit, rules: rules) { _ in accepted.append(index + 1) })
                    await gate.started()
                }
                for index in try XCTUnwrap(input["resultOrder"] as? [Int]) {
                    await gates[index - 1].release()
                    _ = await jobs[index - 1].value
                }
                XCTAssertEqual(accepted.count, 1)
                actual = NSNumber(value: try XCTUnwrap(accepted.first))
            case "form":
                let form = CraftedFormControl()
                let invalid = try list("invalid")
                let excluded = try list("excluded")
                var focused = ""
                for field in try list("fields") where !excluded.contains(field) {
                    let bad = invalid.contains(field)
                    form.register(
                        .init(
                            token: UUID(), id: field, order: nil, start: { Task { !bad } },
                            focus: { _ in focused = field },
                            issue: { bad ? "invalid" : nil }, reset: { _ in }, cancel: {}))
                }
                await form.validate()
                actual = focused as NSString
            case "feedback":
                var pulse = Pulse()
                var sink: [String] = []
                let policy = try XCTUnwrap(CraftedHaptics(rawValue: try string("policy")))
                for event in try list("events") {
                    let cue: CraftedCue? =
                        switch event {
                        case "failedSubmit": .error
                        case "success": .success
                        case "undo": .undo
                        case "reveal": .reveal
                        case "pasteSixDigits": .completed
                        default: nil
                        }
                    if let cue, pulse.fire(cue, mode: policy) {
                        sink.append(cue == .completed ? "otpCompletion" : String(describing: cue))
                    }
                }
                actual = sink as NSArray
            default:
                XCTFail(id)
                continue
            }
            XCTAssertEqual(actual, expected, id)
        }
    }
}
