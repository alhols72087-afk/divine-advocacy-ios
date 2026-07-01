import Foundation
import SwiftData

enum JournalMood: String, Codable, CaseIterable, Identifiable {
    case grateful = "Grateful"
    case hopeful = "Hopeful"
    case weary = "Weary"
    case joyful = "Joyful"
    case reflective = "Reflective"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .grateful: return "hands.clap.fill"
        case .hopeful: return "sun.max.fill"
        case .weary: return "cloud.fill"
        case .joyful: return "face.smiling.fill"
        case .reflective: return "moon.stars.fill"
        }
    }
}

@Model
final class JournalEntry {
    var id: UUID
    var title: String
    var body: String
    var moodRaw: String
    var createdAt: Date
    var updatedAt: Date
    var linkedPrayerID: UUID?

    var mood: JournalMood {
        get { JournalMood(rawValue: moodRaw) ?? .reflective }
        set { moodRaw = newValue.rawValue }
    }

    init(
        title: String,
        body: String,
        mood: JournalMood = .reflective,
        linkedPrayerID: UUID? = nil
    ) {
        self.id = UUID()
        self.title = title
        self.body = body
        self.moodRaw = mood.rawValue
        self.createdAt = Date()
        self.updatedAt = Date()
        self.linkedPrayerID = linkedPrayerID
    }
}
