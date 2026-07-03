import Foundation

struct User: Identifiable, Codable {
    let id: UUID
    var name: String
    var email: String
    var role: UserRole
    var organization: String
    var phone: String?
    var bio: String?
    var joinedDate: Date

    var avatarInitials: String {
        let parts = name.split(separator: " ")
        return parts.prefix(2).compactMap { $0.first }.map(String.init).joined()
    }

    enum UserRole: String, Codable {
        case advocate = "Advocate"
        case paralegal = "Paralegal"
        case attorney = "Attorney"
        case volunteer = "Volunteer"
        case admin = "Admin"
    }

    init(
        id: UUID = UUID(),
        name: String,
        email: String,
        role: UserRole,
        organization: String,
        phone: String? = nil,
        bio: String? = nil
    ) {
        self.id = id
        self.name = name
        self.email = email
        self.role = role
        self.organization = organization
        self.phone = phone
        self.bio = bio
        self.joinedDate = Date()
    }

    static var sample: User {
        User(
            name: "Alexandra Reed",
            email: "alex.reed@divineadvocacy.org",
            role: .advocate,
            organization: "Divine Advocacy Network",
            phone: "+1 (555) 012-3456",
            bio: "Passionate advocate for equal justice and civil rights with over 10 years of experience."
        )
    }
}
