import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }

            IntercessionView()
                .tabItem {
                    Label("Intercession", systemImage: "hands.sparkles.fill")
                }

            ScriptureView()
                .tabItem {
                    Label("Scripture", systemImage: "book.fill")
                }

            JournalView()
                .tabItem {
                    Label("Journal", systemImage: "text.book.closed.fill")
                }

            SettingsView()
                .tabItem {
                    Label("Settings", systemImage: "gearshape.fill")
                }
        }
        .tint(DesignTokens.Colors.gold)
    }
}

#Preview {
    ContentView()
        .environment(PrayerManager())
        .environment(ScriptureManager())
        .environment(JournalManager())
        .environment(NotificationManager())
        .modelContainer(for: [PrayerRequest.self, JournalEntry.self, FavoriteVerse.self], inMemory: true)
}
