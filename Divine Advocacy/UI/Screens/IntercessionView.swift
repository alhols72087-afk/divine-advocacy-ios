import SwiftUI
import SwiftData

enum PrayerFilter: String, CaseIterable, Identifiable {
    case active = "Active"
    case answered = "Answered"
    case all = "All"

    var id: String { rawValue }
}

struct IntercessionView: View {
    @Environment(PrayerManager.self) private var prayerManager
    @Environment(\.modelContext) private var modelContext

    @State private var filter: PrayerFilter = .active
    @State private var showAddPrayer = false
    @State private var selectedPrayer: PrayerRequest?
    @State private var prayerToAnswer: PrayerRequest?
    @State private var answeredNote = ""

    private var prayers: [PrayerRequest] {
        switch filter {
        case .active: return prayerManager.activePrayers(context: modelContext)
        case .answered: return prayerManager.answeredPrayers(context: modelContext)
        case .all: return prayerManager.fetchAll(context: modelContext)
        }
    }

    var body: some View {
        NavigationStack {
            Group {
                if prayers.isEmpty {
                    DAEmptyState(
                        icon: "hands.sparkles",
                        title: "No prayers yet",
                        message: filter == .answered
                            ? "When God answers, mark your prayers here to remember His faithfulness."
                            : "Add people and situations you are lifting up in prayer."
                    )
                } else {
                    List {
                        ForEach(prayers, id: \.id) { prayer in
                            Button {
                                selectedPrayer = prayer
                            } label: {
                                DAPrayerRow(prayer: prayer)
                            }
                            .buttonStyle(.plain)
                            .swipeActions(edge: .leading) {
                                if prayer.isAnswered {
                                    Button("Reopen") {
                                        prayerManager.reopen(prayer, context: modelContext)
                                    }
                                    .tint(DesignTokens.Colors.gold)
                                } else {
                                    Button("Answered") {
                                        prayerToAnswer = prayer
                                    }
                                    .tint(DesignTokens.Colors.success)
                                }
                            }
                            .swipeActions(edge: .trailing, allowsFullSwipe: true) {
                                Button(role: .destructive) {
                                    prayerManager.delete(prayer, context: modelContext)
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
            .navigationTitle("Intercession")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showAddPrayer = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .accessibilityLabel("Add prayer")
                }
            }
            .safeAreaInset(edge: .top) {
                Picker("Filter", selection: $filter) {
                    ForEach(PrayerFilter.allCases) { option in
                        Text(option.rawValue).tag(option)
                    }
                }
                .pickerStyle(.segmented)
                .padding(.horizontal, DesignTokens.Spacing.md)
                .padding(.vertical, DesignTokens.Spacing.sm)
                .background(DesignTokens.Colors.cream)
            }
            .sheet(isPresented: $showAddPrayer) {
                AddPrayerView()
            }
            .sheet(item: $selectedPrayer) { prayer in
                AddPrayerView(prayer: prayer)
            }
            .alert("Mark as Answered", isPresented: Binding(
                get: { prayerToAnswer != nil },
                set: { if !$0 { prayerToAnswer = nil; answeredNote = "" } }
            )) {
                TextField("Optional note", text: $answeredNote)
                Button("Cancel", role: .cancel) {
                    prayerToAnswer = nil
                    answeredNote = ""
                }
                Button("Save") {
                    if let prayer = prayerToAnswer {
                        prayerManager.markAnswered(prayer, note: answeredNote, context: modelContext)
                    }
                    prayerToAnswer = nil
                    answeredNote = ""
                }
            } message: {
                Text("Celebrate God's faithfulness with an optional note.")
            }
        }
    }
}

#Preview {
    IntercessionView()
        .environment(PrayerManager())
        .modelContainer(for: PrayerRequest.self, inMemory: true)
}
