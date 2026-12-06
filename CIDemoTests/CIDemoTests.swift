import SwiftUI
import UIKit
import XCTest
@testable import CIDemo

/// Unit tests for `ContentView`. They run inside the app process, without driving the UI.
@MainActor
final class CIDemoTests: XCTestCase {

    // MARK: - Content

    func testGreetingText() {
        XCTAssertEqual(ContentView.Content.greeting, "Hello, world!")
    }

    func testIconIsAValidSFSymbol() {
        XCTAssertEqual(ContentView.Content.iconName, "globe")
        XCTAssertNotNil(
            UIImage(systemName: ContentView.Content.iconName),
            "'\(ContentView.Content.iconName)' is not an SF Symbol available on this iOS version"
        )
    }

    // MARK: - Accessibility identifiers

    func testAccessibilityIdentifiersAreSetAndUnique() {
        let ids = [ContentView.AccessibilityID.greeting, ContentView.AccessibilityID.icon]
        XCTAssertFalse(ids.contains(where: \.isEmpty), "Accessibility identifiers must not be empty")
        XCTAssertEqual(Set(ids).count, ids.count, "Accessibility identifiers must be unique")
    }
}
