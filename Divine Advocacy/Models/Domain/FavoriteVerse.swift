import Foundation
import SwiftData

@Model
final class FavoriteVerse {
    var id: UUID
    var verseID: String
    var favoritedAt: Date

    init(verseID: String) {
        self.id = UUID()
        self.verseID = verseID
        self.favoritedAt = Date()
    }
}
