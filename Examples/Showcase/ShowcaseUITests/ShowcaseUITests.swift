import XCTest

final class ShowcaseUITests: XCTestCase {
    @MainActor func testBlankSubmitAndExclusion() throws {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Form"].tap()
        app.buttons["Continue"].tap()
        XCTAssertTrue(app.textFields.firstMatch.waitForExistence(timeout: 3))
        XCTAssertEqual(
            app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", "Invalid")).count,
            2)
        app.switches["Enable email"].tap()
        app.buttons["Continue"].tap()
        XCTAssertEqual(
            app.descendants(matching: .any).matching(NSPredicate(format: "label CONTAINS %@", "Invalid")).count,
            1)
    }
    @MainActor func testMotionFieldStaysEditableThroughClear() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Motion"].tap()
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("Lina")
        app.buttons["Clear text"].tap()
        field.typeText("Maya")
        XCTAssertEqual(field.value as? String, "Maya")
    }

    @MainActor func testMotionSearchOpensFiltersAndCollapses() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Motion"].tap()
        app.segmentedControls.buttons["Search"].tap()
        let open = app.buttons["Open search"]
        XCTAssertTrue(open.waitForExistence(timeout: 3))
        open.tap()
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 3))
        field.typeText("Dh")
        let result = app.buttons["Dhaka"]
        XCTAssertTrue(result.waitForExistence(timeout: 2))
        result.tap()
        XCTAssertEqual(field.value as? String, "Dhaka")
        app.buttons["Cancel"].tap()
        XCTAssertTrue(open.waitForExistence(timeout: 3))
    }

    @MainActor func testFamilyDiscoveryAndStudioTransfer() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        let search = app.searchFields.firstMatch
        if !search.exists { app.swipeDown() }
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("splitTrace")
        let use = app.buttons["use-splitTrace"]
        XCTAssertTrue(use.waitForExistence(timeout: 5))
        XCTAssertEqual(app.buttons.matching(identifier: "use-splitTrace").count, 1)
        use.tap()
        XCTAssertTrue(app.staticTexts["SPLITTRACE"].waitForExistence(timeout: 5))
        let field = app.textFields.firstMatch
        field.tap()
        field.typeText("Maya")
        // The software keyboard covers the tab bar on some iPhone runtimes.
        app.buttons["studio-hide-keyboard"].tap()
        let styles = app.tabBars.buttons["Styles"]
        let visible = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "hittable == true"), object: styles)
        XCTAssertEqual(XCTWaiter.wait(for: [visible], timeout: 5), .completed)
        styles.tap()
        if !app.searchFields.firstMatch.exists { app.swipeDown() }
        if app.searchFields.firstMatch.waitForExistence(timeout: 5) {
            let input = app.searchFields.firstMatch
            input.tap()
            if let current = input.value as? String, !current.isEmpty, current != input.placeholderValue {
                input.typeText(String(repeating: XCUIKeyboardKey.delete.rawValue, count: current.count))
            }
            input.typeText("floatingOutline")
            let notched = app.buttons["use-notched"]
            XCTAssertTrue(notched.waitForExistence(timeout: 5))
            notched.tap()
            XCTAssertTrue(app.staticTexts["NOTCHED"].waitForExistence(timeout: 5))
            XCTAssertEqual(app.textFields.firstMatch.value as? String, "Maya")
        } else {
            XCTFail("Styles search is unavailable on returning to the gallery")
        }
    }

    @MainActor func testUndoAfterClear() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("maya@example.com")
        app.buttons["Clear text"].tap()
        let undo = app.buttons["Undo"]
        XCTAssertTrue(undo.waitForExistence(timeout: 2))
        undo.tap()
        XCTAssertEqual(field.value as? String, "maya@example.com")
    }

    @MainActor func testEditorSurvivesExternalReset() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        let field = app.textFields.firstMatch
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("maya@example.com")
        app.buttons["Reset"].tap()
        field.tap()
        field.typeText("other@example.com")
        XCTAssertEqual(field.value as? String, "other@example.com")
    }

    @MainActor func testFloatingEdgeRemainsEditableAcrossFocusAndClear() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("floatingEdge")
        let use = app.buttons["use-floatingEdge"]
        XCTAssertTrue(use.waitForExistence(timeout: 5))
        use.tap()
        XCTAssertTrue(app.staticTexts["FLOATINGEDGE"].waitForExistence(timeout: 5))
        let field = app.textFields.firstMatch
        field.tap()
        field.typeText("Maya")
        app.buttons["studio-hide-keyboard"].tap()
        XCTAssertEqual(field.value as? String, "Maya")
        field.tap()
        app.buttons["Clear text"].tap()
        field.typeText("Lina")
        XCTAssertEqual(field.value as? String, "Lina")
    }
    @MainActor func testTraceCategoryShowsEveryTraceVariant() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        app.buttons["category-text"].tap()
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("Trace")
        XCTAssertTrue(app.buttons["use-trace"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["use-splitTrace"].exists)
        app.swipeUp()
        XCTAssertTrue(app.buttons["use-gradientTrace"].exists)
        XCTAssertTrue(app.buttons["use-cornerTrace"].exists)
    }

    @MainActor func testSegmentCatalogAndStudioTransfer() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        app.buttons["category-pin"].tap()
        let search = app.searchFields.firstMatch
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("connected")
        let use = app.buttons["use-segment-connected"]
        XCTAssertTrue(use.waitForExistence(timeout: 5))
        use.tap()
        XCTAssertTrue(app.staticTexts["FRAME"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.secureTextFields.firstMatch.exists)
    }

    @MainActor func testTokenChipCanBeRemoved() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        let tokens = app.buttons["category-token"]
        XCTAssertTrue(tokens.waitForExistence(timeout: 5))
        tokens.tap()
        let remove = app.buttons.matching(NSPredicate(format: "label == %@", "Remove tag Swift")).firstMatch
        XCTAssertTrue(remove.waitForExistence(timeout: 5))
        remove.tap()
        XCTAssertTrue(
            app.buttons.matching(NSPredicate(format: "label == %@", "Remove tag SwiftUI")).firstMatch.exists)
    }

    @MainActor func testSpecializedPasswordAndSearchVariants() {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        app.buttons["category-secure"].tap()
        let search = app.searchFields.firstMatch
        if !search.exists { app.swipeDown() }
        XCTAssertTrue(search.waitForExistence(timeout: 5))
        search.tap()
        search.typeText("concealed")
        XCTAssertTrue(app.staticTexts["preview-secure-secure-concealed"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["Show password"].exists)
        // Relaunch instead of retaining the navigation/search state.
        app.terminate()
        app.launch()
        app.tabBars.buttons["Styles"].tap()
        app.buttons["category-search"].tap()
        let searchStyles = app.searchFields.firstMatch
        if !searchStyles.exists { app.swipeDown() }
        XCTAssertTrue(searchStyles.waitForExistence(timeout: 5))
        searchStyles.tap()
        searchStyles.typeText("expandable")
        XCTAssertTrue(app.staticTexts["preview-search-search-expandable"].waitForExistence(timeout: 5))
        let open = app.buttons["Open search"]
        XCTAssertTrue(open.waitForExistence(timeout: 5))
        open.tap()
        XCTAssertTrue(app.buttons["Cancel"].waitForExistence(timeout: 5))
    }

    @MainActor private func interactionRecipe() -> XCUIApplication {
        let app = XCUIApplication()
        app.launchArguments = ["-AppleLanguages", "(en)"]
        app.launch()
        app.tabBars.buttons["Recipes"].tap()
        app.buttons["Interactive phone and dropdown"].tap()
        XCTAssertTrue(app.navigationBars["Interactive inputs"].waitForExistence(timeout: 5))
        return app
    }

    @MainActor func testPhoneCountrySelectionAndGroupedTypingDoesNotCrash() {
        let app = interactionRecipe()
        let picker = app.buttons["crafted-country-picker"]
        XCTAssertTrue(picker.waitForExistence(timeout: 5))
        picker.tap()
        let find = app.textFields["Find a country"]
        XCTAssertTrue(find.waitForExistence(timeout: 5))
        find.tap()
        find.typeText("United States")
        let country = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "United States")).firstMatch
        XCTAssertTrue(country.waitForExistence(timeout: 5))
        country.tap()
        let field = app.textFields["Phone number"]
        XCTAssertTrue(field.waitForExistence(timeout: 5))
        field.tap()
        field.typeText("2025550100")
        XCTAssertEqual(field.value as? String, "202 555 0100")
        app.buttons["crafted-clear"].firstMatch.tap()
        field.typeText("1234567890")
        XCTAssertEqual(field.value as? String, "123 456 7890")
        field.typeText(XCUIKeyboardKey.delete.rawValue)
        XCTAssertEqual(field.value as? String, "123 456 789")
    }

    @MainActor func testFloatingStackedDropdownOverlaysAndFitsContent() {
        let app = interactionRecipe()
        let input = app.textFields["City"]
        let next = app.staticTexts["interaction-next"]
        XCTAssertTrue(input.waitForExistence(timeout: 5))
        XCTAssertTrue(next.exists)
        let before = next.frame.minY - input.frame.maxY
        app.buttons["crafted-combo-arrow"].tap()
        let option = app.buttons["Dhaka"]
        XCTAssertTrue(option.waitForExistence(timeout: 5))
        let panel = app.descendants(matching: .any).matching(identifier: "crafted-combo-floating-panel")
            .firstMatch
        XCTAssertTrue(panel.waitForExistence(timeout: 5))
        let after = next.frame.minY - input.frame.maxY
        XCTAssertEqual(after, before, accuracy: 5)
        let fullHeight = panel.frame.height
        XCTAssertLessThan(fullHeight, 165)
        XCTAssertGreaterThanOrEqual(panel.frame.minY, app.buttons["crafted-combo-arrow"].frame.maxY)
        input.tap()
        input.typeText("Dh")
        XCTAssertEqual(input.value as? String, "Dh")
        let removedOption = XCTNSPredicateExpectation(
            predicate: NSPredicate(format: "exists == false"), object: app.buttons["Tokyo"])
        XCTAssertEqual(XCTWaiter.wait(for: [removedOption], timeout: 5), .completed)
        XCTAssertLessThan(panel.frame.height, fullHeight - 10)
        option.tap()
        XCTAssertEqual(input.value as? String, "Dhaka")
        XCTAssertFalse(app.buttons["Tokyo"].exists)
    }
}
