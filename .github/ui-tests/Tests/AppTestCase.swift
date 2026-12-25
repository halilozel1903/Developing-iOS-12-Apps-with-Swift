import XCTest

/// Launches the installed app of a lecture before each test and saves screenshots for the README.
@MainActor
class AppTestCase: XCTestCase {
    class var lecture: Int { 0 }
    var app: XCUIApplication!

    override func setUp() async throws {
        continueAfterFailure = false
        app = XCUIApplication(bundleIdentifier: "com.halil.ozel.MatchingGame.Lecture\(Self.lecture)")
        app.launch()
        XCTAssertTrue(app.staticTexts["Flips: 0"].waitForExistence(timeout: 15))
    }

    func screenshot(_ name: String) throws {
        guard let folder = ProcessInfo.processInfo.environment["SCREENSHOTS"] else { return }
        let url = URL(fileURLWithPath: folder).appendingPathComponent("\(name).png")
        try XCUIScreen.main.screenshot().pngRepresentation.write(to: url)
    }
}
