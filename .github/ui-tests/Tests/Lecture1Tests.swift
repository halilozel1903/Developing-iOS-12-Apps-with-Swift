import XCTest

final class Lecture1Tests: AppTestCase {
    override class var lecture: Int { 1 }

    func testCardsFlipBothWays() throws {
        let cards = app.buttons
        XCTAssertEqual(cards.count, 4)
        cards.element(boundBy: 0).tap()
        cards.element(boundBy: 1).tap()
        XCTAssertEqual(cards.element(boundBy: 0).label, "🎃")
        XCTAssertEqual(cards.element(boundBy: 1).label, "👻")
        XCTAssertTrue(app.staticTexts["Flips: 2"].exists)
        try screenshot("lecture-1")

        cards.element(boundBy: 0).tap()
        XCTAssertNotEqual(cards.element(boundBy: 0).label, "🎃")
        XCTAssertTrue(app.staticTexts["Flips: 3"].exists)
    }
}
