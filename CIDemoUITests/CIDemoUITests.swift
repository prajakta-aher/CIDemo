import XCTest

/// UI tests: launch the real app in the simulator and interact with it like a user would.
/// UI tests run in a separate process, so they can't `@testable import CIDemo`;
/// the identifiers below must match `ContentView.AccessibilityID`.
final class CIDemoUITests: XCTestCase {

    private enum ID {
        static let greeting = "contentView.greeting"
        static let icon = "contentView.icon"
    }

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        // Stop at the first failure: later steps depend on earlier ones.
        continueAfterFailure = false
        XCUIDevice.shared.orientation = .portrait
    }

    override func tearDownWithError() throws {
        XCUIDevice.shared.orientation = .portrait
        app = nil
    }

    @MainActor
    private func launchApp() {
        app = XCUIApplication()
        app.launch()
    }

    // MARK: - Content

    @MainActor
    func testGreetingIsShown() {
        launchApp()
        let greeting = app.staticTexts[ID.greeting]
        XCTAssertTrue(greeting.waitForExistence(timeout: 10))
        XCTAssertEqual(greeting.label, "Hello, world!")
    }

    // MARK: - Screenshot (kept in the .xcresult for reviewing CI runs)

    @MainActor
    func testLaunchScreenshot() {
        launchApp()
        XCTAssertTrue(app.staticTexts[ID.greeting].waitForExistence(timeout: 10))
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Launch Screen"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
