import Foundation
import SwiftData

@Observable
@MainActor
final class JournalManager {
    func fetchAll(context: ModelContext) -> [JournalEntry] {
        let descriptor = FetchDescriptor<JournalEntry>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        return (try? context.fetch(descriptor)) ?? []
    }

    func search(_ query: String, context: ModelContext) -> [JournalEntry] {
        let trimmed = query.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return fetchAll(context: context) }

        return fetchAll(context: context).filter {
            $0.title.localizedCaseInsensitiveContains(trimmed)
                || $0.body.localizedCaseInsensitiveContains(trimmed)
        }
    }

    func add(
        title: String,
        body: String,
        mood: JournalMood,
        linkedPrayerID: UUID?,
        context: ModelContext
    ) {
        let entry = JournalEntry(
            title: title,
            body: body,
            mood: mood,
            linkedPrayerID: linkedPrayerID
        )
        context.insert(entry)
        save(context: context)
    }

    func update(
        _ entry: JournalEntry,
        title: String,
        body: String,
        mood: JournalMood,
        context: ModelContext
    ) {
        entry.title = title
        entry.body = body
        entry.mood = mood
        entry.updatedAt = Date()
        save(context: context)
    }

    func delete(_ entry: JournalEntry, context: ModelContext) {
        context.delete(entry)
        save(context: context)
    }

    private func save(context: ModelContext) {
        try? context.save()
    }
}
