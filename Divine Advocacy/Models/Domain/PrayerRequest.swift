import Foundation
import SwiftData

enum PrayerCategory: String, Codable, CaseIterable, Identifiable {
    case person = "Person"
    case situation = "Situation"
    case gratitude = "Gratitude"
    case other = "Other"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .person: return "person.fill"
        case .situation: return "exclamationmark.bubble.fill"
        case .gratitude: return "heart.fill"
        case .other: return "ellipsis.circle.fill"
        }
    }
}

@Model
final class PrayerRequest {
    var id: UUID
    var title: String
    var details: String
    var categoryRaw: String
    var createdAt: Date
    var updatedAt: Date
    var isAnswered: Bool
    var answeredAt: Date?
    var answeredNote: String?

    var category: PrayerCategory {
        get { PrayerCategory(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }

    init(
        title: String,
        details: String = "",
        category: PrayerCategory = .person,
        isAnswered: Bool = false
    ) {
        self.id = UUID()
        self.title = title
        self.details = details
        self.categoryRaw = category.rawValue
        self.createdAt = Date()
        self.updatedAt = Date()
        self.isAnswered = isAnswered
        self.answeredAt = nil
        self.answeredNote = nil
    }
}
