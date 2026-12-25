import XCTest

final class Lecture2Tests: AppTestCase {
    override class var lecture: Int { 2 }

    /// Tries the cards in order until every pair is found.
    func testFindsEveryPair() throws {
        let cards = app.buttons
        let count = 8
        XCTAssertEqual(cards.count, count)
        var matched = Set<Int>()
        var flips = 0
        var savedGame = false

        for first in 0..<count where !matched.contains(first) {
            for second in (first + 1)..<count where !matched.contains(second) {
                cards.element(boundBy: first).tap()
                cards.element(boundBy: second).tap()
                flips += 2
                XCTAssertTrue(app.staticTexts["Flips: \(flips)"].exists)
                let isPair = cards.element(boundBy: first).label == cards.element(boundBy: second).label
                if !isPair, !matched.isEmpty, !savedGame {
                    try screenshot("lecture-2-game")
                    savedGame = true
                }
                if isPair {
                    if matched.isEmpty { try screenshot("lecture-2-pair") }
                    matched.formUnion([first, second])
                    break
                }
            }
        }
        XCTAssertEqual(matched.count, count)

        // A matched card no longer counts.
        cards.element(boundBy: 0).tap()
        XCTAssertTrue(app.staticTexts["Flips: \(flips)"].exists)
    }
}
