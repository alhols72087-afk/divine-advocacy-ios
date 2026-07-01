import SwiftUI
import SwiftData

struct AddJournalEntryView: View {
    @Environment(JournalManager.self) private var journalManager
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var entry: JournalEntry?

    @State private var title = ""
    @State private var bodyText = ""
    @State private var mood: JournalMood = .reflective

    private var isEditing: Bool { entry != nil }
    private var canSave: Bool {
        !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && !bodyText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Entry") {
                    TextField("Title", text: $title)
                    TextField("Reflection", text: $bodyText, axis: .vertical)
                        .lineLimit(5...12)
                }

                Section("Mood") {
                    Picker("Mood", selection: $mood) {
                        ForEach(JournalMood.allCases) { option in
                            Label(option.rawValue, systemImage: option.iconName).tag(option)
                        }
                    }
                }
            }
            .navigationTitle(isEditing ? "Edit Entry" : "New Entry")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") { save() }
                        .disabled(!canSave)
                }
            }
            .onAppear(perform: loadExisting)
        }
    }

    private func loadExisting() {
        guard let entry else { return }
        title = entry.title
        bodyText = entry.body
        mood = entry.mood
    }

    private func save() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedBody = bodyText.trimmingCharacters(in: .whitespacesAndNewlines)

        if let entry {
            journalManager.update(
                entry,
                title: trimmedTitle,
                body: trimmedBody,
                mood: mood,
                context: modelContext
            )
        } else {
            journalManager.add(
                title: trimmedTitle,
                body: trimmedBody,
                mood: mood,
                linkedPrayerID: nil,
                context: modelContext
            )
        }
        dismiss()
    }
}

#Preview {
    AddJournalEntryView()
        .environment(JournalManager())
        .modelContainer(for: JournalEntry.self, inMemory: true)
}
