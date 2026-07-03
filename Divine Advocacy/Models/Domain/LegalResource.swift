import Foundation

enum ResourceCategory: String, CaseIterable, Codable {
    case legalGuides = "Legal Guides"
    case templates = "Templates"
    case contacts = "Contacts"
    case articles = "Articles"
    case videos = "Videos"

    var icon: String {
        switch self {
        case .legalGuides: return "book.fill"
        case .templates: return "doc.text.fill"
        case .contacts: return "person.crop.circle.fill"
        case .articles: return "newspaper.fill"
        case .videos: return "play.rectangle.fill"
        }
    }
}

struct LegalResource: Identifiable, Codable {
    let id: UUID
    var title: String
    var description: String
    var category: ResourceCategory
    var tags: [String]
    var isFeatured: Bool
    var url: String?
    var publishedDate: Date
    var readTimeMinutes: Int

    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        category: ResourceCategory,
        tags: [String] = [],
        isFeatured: Bool = false,
        url: String? = nil,
        readTimeMinutes: Int = 5
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.category = category
        self.tags = tags
        self.isFeatured = isFeatured
        self.url = url
        self.publishedDate = Date()
        self.readTimeMinutes = readTimeMinutes
    }

    static var sampleData: [LegalResource] {
        [
            LegalResource(
                title: "Know Your Employment Rights",
                description: "A comprehensive guide to understanding your rights as an employee, including wrongful termination, harassment, and discrimination protections.",
                category: .legalGuides,
                tags: ["Employment", "Rights", "Workplace"],
                isFeatured: true,
                readTimeMinutes: 12
            ),
            LegalResource(
                title: "Tenant Rights Handbook",
                description: "Essential information for renters about eviction protections, security deposits, habitability standards, and how to fight back legally.",
                category: .legalGuides,
                tags: ["Housing", "Tenant", "Eviction"],
                isFeatured: true,
                readTimeMinutes: 15
            ),
            LegalResource(
                title: "Demand Letter Template",
                description: "Professional demand letter template for employment disputes. Fully customizable for wrongful termination, wage theft, and harassment cases.",
                category: .templates,
                tags: ["Employment", "Template", "Legal Letter"],
                readTimeMinutes: 3
            ),
            LegalResource(
                title: "Immigration Visa Guide",
                description: "Step-by-step guide to understanding visa types, application processes, documentation requirements, and common pitfalls to avoid.",
                category: .legalGuides,
                tags: ["Immigration", "Visa", "Documentation"],
                readTimeMinutes: 20
            ),
            LegalResource(
                title: "EEOC Discrimination Complaint",
                description: "Template and walkthrough for filing discrimination complaints with the EEOC and corresponding state agencies.",
                category: .templates,
                tags: ["Discrimination", "EEOC", "Civil Rights"],
                readTimeMinutes: 5
            ),
            LegalResource(
                title: "Understanding Your Civil Rights",
                description: "An overview of civil rights protections under federal and state law, including the Civil Rights Act, ADA, and related legislation.",
                category: .articles,
                tags: ["Civil Rights", "Federal Law", "Protections"],
                readTimeMinutes: 8
            ),
            LegalResource(
                title: "How to File a Police Misconduct Complaint",
                description: "Detailed guide on documenting incidents and filing formal complaints through civilian oversight boards and the DOJ.",
                category: .articles,
                tags: ["Civil Rights", "Police", "Complaints"],
                readTimeMinutes: 10
            ),
            LegalResource(
                title: "Free Legal Aid Directory",
                description: "Nationwide directory of legal aid societies, pro bono clinics, and nonprofit law offices offering free or reduced-cost services.",
                category: .contacts,
                tags: ["Legal Aid", "Pro Bono", "Free Services"],
                isFeatured: true,
                readTimeMinutes: 2
            )
        ]
    }
}
