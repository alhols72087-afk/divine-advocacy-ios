import Foundation
import SwiftData

@Observable
@MainActor
final class ScriptureManager {
    private(set) var verses: [ScriptureVerse] = []
    private(set) var loadError: String?

    init() {
        loadVerses()
    }

    func loadVerses() {
        guard let url = Bundle.main.url(forResource: "ScriptureData", withExtension: "json") else {
            loadError = "Scripture data file not found."
            verses = Self.fallbackVerses
            return
        }

        do {
            let data = try Data(contentsOf: url)
            let decoded = try JSONDecoder().decode(ScriptureDataFile.self, from: data)
            verses = decoded.verses
            loadError = nil
        } catch {
            loadError = error.localizedDescription
            verses = Self.fallbackVerses
        }
    }

    func dailyVerse(for date: Date = .now) -> ScriptureVerse {
        guard !verses.isEmpty else { return Self.fallbackVerses[0] }
        let dayOfYear = Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 1
        let index = (dayOfYear - 1) % verses.count
        return verses[index]
    }

    func verses(for category: ScriptureCategory) -> [ScriptureVerse] {
        verses.filter { $0.categoryEnum == category }
    }

    func verse(byID id: String) -> ScriptureVerse? {
        verses.first { $0.id == id }
    }

    func isFavorite(verseID: String, context: ModelContext) -> Bool {
        let descriptor = FetchDescriptor<FavoriteVerse>(
            predicate: #Predicate { $0.verseID == verseID }
        )
        let results = (try? context.fetch(descriptor)) ?? []
        return !results.isEmpty
    }

    func toggleFavorite(verseID: String, context: ModelContext) {
        let descriptor = FetchDescriptor<FavoriteVerse>(
            predicate: #Predicate { $0.verseID == verseID }
        )
        if let existing = (try? context.fetch(descriptor))?.first {
            context.delete(existing)
        } else {
            context.insert(FavoriteVerse(verseID: verseID))
        }
        try? context.save()
    }

    func favoriteVerses(context: ModelContext) -> [ScriptureVerse] {
        let descriptor = FetchDescriptor<FavoriteVerse>(
            sortBy: [SortDescriptor(\.favoritedAt, order: .reverse)]
        )
        let favorites = (try? context.fetch(descriptor)) ?? []
        return favorites.compactMap { verse(byID: $0.verseID) }
    }

    private static let fallbackVerses: [ScriptureVerse] = [
        ScriptureVerse(
            id: "fallback-1",
            reference: "1 John 2:1",
            text: "My dear children, I write this to you so that you will not sin. But if anybody does sin, we have an advocate with the Father—Jesus Christ, the Righteous One.",
            category: "Advocacy",
            theme: "Christ our Advocate"
        ),
    ]
}
