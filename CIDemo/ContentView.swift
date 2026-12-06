import SwiftUI

struct ContentView: View {
    /// Values the screen shows, kept in one place so tests can check them.
    enum Content {
        static let greeting = "Hello, world!"
        static let iconName = "globe"
    }

    /// Stable identifiers UI tests use to find elements, independent of the displayed text.
    enum AccessibilityID {
        static let greeting = "contentView.greeting"
        static let icon = "contentView.icon"
    }

    var body: some View {
        VStack {
            Image(systemName: Content.iconName)
                .imageScale(.large)
                .foregroundStyle(.tint)
                .accessibilityIdentifier(AccessibilityID.icon)
            Text(Content.greeting)
                .accessibilityIdentifier(AccessibilityID.greeting)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
