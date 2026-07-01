import SwiftData
import SwiftUI

@main
struct DivineAdvocacyApp: App {
    @State private var prayerManager = PrayerManager()
    @State private var scriptureManager = ScriptureManager()
    @State private var journalManager = JournalManager()
    @State private var notificationManager = NotificationManager()

    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            PrayerRequest.self,
            JournalEntry.self,
            FavoriteVerse.self,
        ])
        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )
        do {
            return try ModelContainer(for: schema, configurations: [configuration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(prayerManager)
                .environment(scriptureManager)
                .environment(journalManager)
                .environment(notificationManager)
        }
        .modelContainer(sharedModelContainer)
    }
}
