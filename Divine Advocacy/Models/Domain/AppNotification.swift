import Foundation

struct AppNotification: Identifiable, Codable {
    let id: UUID
    var title: String
    var message: String
    var type: NotificationType
    var isRead: Bool
    var createdDate: Date
    var relatedCaseId: UUID?

    enum NotificationType: String, Codable {
        case caseUpdate = "Case Update"
        case deadline = "Deadline"
        case message = "Message"
        case alert = "Alert"
        case system = "System"

        var icon: String {
            switch self {
            case .caseUpdate: return "briefcase.fill"
            case .deadline: return "calendar.badge.exclamationmark"
            case .message: return "message.fill"
            case .alert: return "exclamationmark.triangle.fill"
            case .system: return "gear"
            }
        }
    }

    init(
        id: UUID = UUID(),
        title: String,
        message: String,
        type: NotificationType,
        isRead: Bool = false,
        relatedCaseId: UUID? = nil
    ) {
        self.id = id
        self.title = title
        self.message = message
        self.type = type
        self.isRead = isRead
        self.createdDate = Date()
        self.relatedCaseId = relatedCaseId
    }

    static var sampleData: [AppNotification] {
        [
            AppNotification(
                title: "Case Status Updated",
                message: "Wrongful Termination Case has been moved to Active.",
                type: .caseUpdate
            ),
            AppNotification(
                title: "Upcoming Deadline",
                message: "Eviction Defense response is due in 3 days.",
                type: .deadline
            ),
            AppNotification(
                title: "New Resource Available",
                message: "Updated EEOC guidelines are now in the Resources section.",
                type: .system,
                isRead: true
            )
        ]
    }
}
