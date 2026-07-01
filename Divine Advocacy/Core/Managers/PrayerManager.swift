import Foundation
import SwiftData

@Observable
@MainActor
final class PrayerManager {
    func fetchAll(context: ModelContext) -> [PrayerRequest] {
        let descriptor = FetchDescriptor<PrayerRequest>(
            sortBy: [SortDescriptor(\.updatedAt, order: .reverse)]
        )
        return (try? context.fetch(descriptor)) ?? []
    }

    func activePrayers(context: ModelContext) -> [PrayerRequest] {
        fetchAll(context: context).filter { !$0.isAnswered }
    }

    func answeredPrayers(context: ModelContext) -> [PrayerRequest] {
        fetchAll(context: context).filter(\.isAnswered)
    }

    func add(
        title: String,
        details: String,
        category: PrayerCategory,
        context: ModelContext
    ) {
        let prayer = PrayerRequest(title: title, details: details, category: category)
        context.insert(prayer)
        save(context: context)
    }

    func update(
        _ prayer: PrayerRequest,
        title: String,
        details: String,
        category: PrayerCategory,
        context: ModelContext
    ) {
        prayer.title = title
        prayer.details = details
        prayer.category = category
        prayer.updatedAt = Date()
        save(context: context)
    }

    func markAnswered(_ prayer: PrayerRequest, note: String, context: ModelContext) {
        prayer.isAnswered = true
        prayer.answeredAt = Date()
        prayer.answeredNote = note
        prayer.updatedAt = Date()
        save(context: context)
    }

    func reopen(_ prayer: PrayerRequest, context: ModelContext) {
        prayer.isAnswered = false
        prayer.answeredAt = nil
        prayer.answeredNote = nil
        prayer.updatedAt = Date()
        save(context: context)
    }

    func delete(_ prayer: PrayerRequest, context: ModelContext) {
        context.delete(prayer)
        save(context: context)
    }

    private func save(context: ModelContext) {
        try? context.save()
    }
}
