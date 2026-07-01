import Foundation

enum CaseStatus: String, CaseIterable, Codable {
    case new = "New"
    case active = "Active"
    case pending = "Pending"
    case resolved = "Resolved"
    case closed = "Closed"
}

enum CaseType: String, CaseIterable, Codable {
    case employment = "Employment"
    case housing = "Housing"
    case immigration = "Immigration"
    case familyLaw = "Family Law"
    case civilRights = "Civil Rights"
    case consumerRights = "Consumer Rights"
    case other = "Other"
}

struct AdvocacyCase: Identifiable, Codable {
    let id: UUID
    var title: String
    var description: String
    var type: CaseType
    var status: CaseStatus
    var clientName: String
    var createdDate: Date
    var updatedDate: Date
    var notes: [CaseNote]
    var priority: Priority

    enum Priority: String, CaseIterable, Codable {
        case low = "Low"
        case medium = "Medium"
        case high = "High"
        case urgent = "Urgent"
    }

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        type: CaseType,
        status: CaseStatus = .new,
        clientName: String,
        priority: Priority = .medium,
        notes: [CaseNote] = []
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.type = type
        self.status = status
        self.clientName = clientName
        self.priority = priority
        self.createdDate = Date()
        self.updatedDate = Date()
        self.notes = notes
    }
}

struct CaseNote: Identifiable, Codable {
    let id: UUID
    var content: String
    var createdDate: Date
    var author: String

    init(id: UUID = UUID(), content: String, author: String) {
        self.id = id
        self.content = content
        self.createdDate = Date()
        self.author = author
    }
}

extension AdvocacyCase {
    static var sampleData: [AdvocacyCase] {
        [
            AdvocacyCase(
                title: "Wrongful Termination Case",
                description: "Client was terminated without proper notice and severance pay after 8 years of service.",
                type: .employment,
                status: .active,
                clientName: "John Martinez",
                priority: .high
            ),
            AdvocacyCase(
                title: "Unlawful Eviction Defense",
                description: "Tenant facing eviction without the legally required 30-day notice period.",
                type: .housing,
                status: .pending,
                clientName: "Sarah Johnson",
                priority: .urgent
            ),
            AdvocacyCase(
                title: "Work Visa Application",
                description: "Assistance with H-1B visa documentation, employer sponsorship, and USCIS filing.",
                type: .immigration,
                status: .new,
                clientName: "Wei Chen",
                priority: .medium
            ),
            AdvocacyCase(
                title: "Child Custody Mediation",
                description: "Negotiating fair custody arrangement with focus on child well-being.",
                type: .familyLaw,
                status: .active,
                clientName: "Emma Williams",
                priority: .high
            ),
            AdvocacyCase(
                title: "Workplace Discrimination Complaint",
                description: "Filing EEOC complaint for documented racial discrimination in promotions.",
                type: .civilRights,
                status: .resolved,
                clientName: "David Thompson",
                priority: .medium
            )
        ]
    }
}
