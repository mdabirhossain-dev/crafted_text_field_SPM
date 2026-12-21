import XCTest

@testable import CraftedTextField

final class SliceTests: XCTestCase {
    func testPracticalSyntax() {
        XCTAssertTrue(EmailSyntax.accepts("Ab+tag@example.com"))
        for bad in ["@x.io", "a@b", "..x@a.org", "x@y..z", "x@.com", "a b@b.cd", "x@@z.com"] {
            XCTAssertFalse(EmailSyntax.accepts(bad))
        }
    }
    @MainActor func testClearGate() async {
        let undo = UndoBuffer()
        undo.store("value", caret: 9, sensitive: false)
        XCTAssertEqual(undo.take()?.caret, 5)
        XCTAssertNil(undo.take())
        undo.store("value", caret: 4, sensitive: true)
        XCTAssertFalse(undo.available)
    }
}
