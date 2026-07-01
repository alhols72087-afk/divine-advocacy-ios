import SwiftUI
import SwiftData

struct AddPrayerView: View {
    @Environment(PrayerManager.self) private var prayerManager
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    var prayer: PrayerRequest?

    @State private var title = ""
    @State private var details = ""
    @State private var category: PrayerCategory = .person

    private var isEditing: Bool { prayer != nil }
    private var canSave: Bool { !title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }

    var body: some View {
        NavigationStack {
            Form {
                Section("Prayer") {
                    TextField("Title", text: $title)
                    TextField("Details (optional)", text: $details, axis: .vertical)
                        .lineLimit(3...6)
                }

                Section("Category") {
                    Picker("Category", selection: $category) {
                        ForEach(PrayerCategory.allCases) { cat in
                            Label(cat.rawValue, systemImage: cat.iconName).tag(cat)
                        }
                    }
                }
            }
            .navigationTitle(isEditing ? "Edit Prayer" : "New Prayer")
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
        guard let prayer else { return }
        title = prayer.title
        details = prayer.details
        category = prayer.category
    }

    private func save() {
        let trimmedTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let trimmedDetails = details.trimmingCharacters(in: .whitespacesAndNewlines)

        if let prayer {
            prayerManager.update(
                prayer,
                title: trimmedTitle,
                details: trimmedDetails,
                category: category,
                context: modelContext
            )
        } else {
            prayerManager.add(
                title: trimmedTitle,
                details: trimmedDetails,
                category: category,
                context: modelContext
            )
        }
        dismiss()
    }
}

#Preview {
    AddPrayerView()
        .environment(PrayerManager())
        .modelContainer(for: PrayerRequest.self, inMemory: true)
}
