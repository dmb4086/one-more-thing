import SwiftUI
import SwiftData

@main
struct OneMoreThingApp: App {
    var body: some Scene {
        WindowGroup {
            RootView()
                .modelContainer(for: [Item.self, UserProfile.self])
        }
    }
}
