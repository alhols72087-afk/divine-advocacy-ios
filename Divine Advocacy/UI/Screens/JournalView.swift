import SwiftUI
import SwiftData

struct JournalView: View {
    @Environment(JournalManager.self) private var journalManager
    @Environment(\.modelContext) private var modelContext

    @State private var searchText = ""
    @State private var showAddEntry = false
    @State private var selectedEntry: JournalEntry?

    private var entries: [JournalEntry] {
        journalManager.search(searchText, context: modelContext)
    }

    var body: some View {
        NavigationStack {
            Group {
                if entries.isEmpty {
                    DAEmptyState(
                        icon: "text.book.closed",
                        title: searchText.isEmpty ? "Journal is empty" : "No matches",
                        message: searchText.isEmpty
                            ? "Record prayers, reflections, and moments of gratitude."
                            : "Try a different search term."
                    )
                } else {
                    List {
                        ForEach(entries, id: \.id) { entry in
                            Button {
                                selectedEntry = entry
                            } label: {
                                journalRow(entry)
                            }
                            .buttonStyle(.plain)
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    journalManager.delete(entry, context: modelContext)
                                } label: {
                                    Label("Delete", systemImage: "trash")
                                }
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .background(DesignTokens.Colors.cream.ignoresSafeArea())
            .navigationTitle("Journal")
            .searchable(text: $searchText, prompt: "Search entries")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddEntry = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add journal entry")
                }
            }
            .sheet(isPresented: $showAddEntry) {
                AddJournalEntryView()
            }
            .sheet(item: $selectedEntry) { entry in
                AddJournalEntryView(entry: entry)
            }
        }
    }

    private func journalRow(_ entry: JournalEntry) -> some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
            HStack {
                Image(systemName: entry.mood.iconName)
                    .foregroundStyle(DesignTokens.Colors.gold)
                Text(entry.title)
                    .font(DesignTokens.Typography.body().weight(.semibold))
                    .foregroundStyle(DesignTokens.Colors.textPrimary)
                Spacer()
                Text(entry.createdAt.formatted(date: .abbreviated, time: .omitted))
                    .font(DesignTokens.Typography.label())
                    .foregroundStyle(DesignTokens.Colors.textSecondary)
            }

            Text(entry.body)
                .font(DesignTokens.Typography.caption())
                .foregroundStyle(DesignTokens.Colors.textSecondary)
                .lineLimit(2)
        }
        .padding(.vertical, DesignTokens.Spacing.xs)
    }
}

#Preview {
    JournalView()
        .environment(JournalManager())
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
