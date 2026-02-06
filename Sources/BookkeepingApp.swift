import SwiftUI
import SwiftData

@main
struct BookkeepingApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Transaction.self])
    }
}
