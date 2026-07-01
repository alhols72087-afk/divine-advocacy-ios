import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(PrayerManager.self) private var prayerManager
    @Environment(ScriptureManager.self) private var scriptureManager
    @Environment(JournalManager.self) private var journalManager
    @Environment(\.modelContext) private var modelContext

    @State private var showAddPrayer = false
    @State private var showAddJournal = false

    private var activeCount: Int { prayerManager.activePrayers(context: modelContext).count }
    private var answeredCount: Int { prayerManager.answeredPrayers(context: modelContext).count }
    private var journalCount: Int { journalManager.fetchAll(context: modelContext).count }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
                    header

                    DACard {
                        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                            Text("Verse of the Day")
                                .font(DesignTokens.Typography.label())
                                .foregroundStyle(DesignTokens.Colors.gold)
                                .tracking(1.2)

                            DAScriptureCard(verse: scriptureManager.dailyVerse())
                        }
                    }
                    .padding(.horizontal, DesignTokens.Spacing.md)

                    HStack(spacing: DesignTokens.Spacing.md) {
                        DAStatCard(value: "\(activeCount)", label: "Active Prayers", icon: "hands.sparkles.fill")
                        DAStatCard(value: "\(answeredCount)", label: "Answered", icon: "checkmark.seal.fill")
                    }
                    .padding(.horizontal, DesignTokens.Spacing.md)

                    DAStatCard(value: "\(journalCount)", label: "Journal Entries", icon: "text.book.closed.fill")
                        .padding(.horizontal, DesignTokens.Spacing.md)

                    VStack(spacing: DesignTokens.Spacing.sm) {
                        DAPrimaryButton("Add Prayer Request", icon: "plus.circle.fill") {
                            showAddPrayer = true
                        }
                        Button("Write in Journal") {
                            showAddJournal = true
                        }
                        .font(DesignTokens.Typography.body().weight(.medium))
                        .foregroundStyle(DesignTokens.Colors.navy)
                    }
                    .padding(.horizontal, DesignTokens.Spacing.md)
                }
                .padding(.vertical, DesignTokens.Spacing.md)
            }
            .background(DesignTokens.Colors.cream.ignoresSafeArea())
            .navigationTitle("Divine Advocacy")
            .sheet(isPresented: $showAddPrayer) {
                AddPrayerView()
            }
            .sheet(isPresented: $showAddJournal) {
                AddJournalEntryView()
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
            Text(greeting)
                .font(DesignTokens.Typography.caption())
                .foregroundStyle(DesignTokens.Colors.textSecondary)

            Text("Your Advocate is with you")
                .font(DesignTokens.Typography.serifTitle(26))
                .foregroundStyle(DesignTokens.Colors.navy)
        }
        .padding(.horizontal, DesignTokens.Spacing.md)
    }

    private var greeting: String {
        let hour = Calendar.current.component(.hour, from: .now)
        switch hour {
        case 5..<12: return "Good morning"
        case 12..<17: return "Good afternoon"
        default: return "Good evening"
        }
    }
}

#Preview {
    HomeView()
        .environment(PrayerManager())
        .environment(ScriptureManager())
        .environment(JournalManager())
        .environment(NotificationManager())
        .modelContainer(for: [PrayerRequest.self, JournalEntry.self, FavoriteVerse.self], inMemory: true)
}
