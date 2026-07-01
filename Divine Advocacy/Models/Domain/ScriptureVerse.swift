import Foundation

struct ScriptureVerse: Identifiable, Codable, Hashable, Sendable {
    let id: String
    let reference: String
    let text: String
    let category: String
    let theme: String

    var categoryEnum: ScriptureCategory {
        ScriptureCategory(rawValue: category) ?? .comfort
    }
}

enum ScriptureCategory: String, CaseIterable, Identifiable, Sendable {
    case advocacy = "Advocacy"
    case intercession = "Intercession"
    case comfort = "Comfort"
    case hope = "Hope"

    var id: String { rawValue }

    var iconName: String {
        switch self {
        case .advocacy: return "shield.fill"
        case .intercession: return "hands.sparkles.fill"
        case .comfort: return "heart.circle.fill"
        case .hope: return "sun.horizon.fill"
        }
    }
}

struct ScriptureDataFile: Codable, Sendable {
    let verses: [ScriptureVerse]
}
