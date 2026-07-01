import Foundation
import Combine

@MainActor
class ResourceManager: ObservableObject {
    @Published var resources: [LegalResource] = []
    @Published var searchText: String = ""
    @Published var selectedCategory: ResourceCategory?

    static let shared = ResourceManager()

    private init() {
        resources = LegalResource.sampleData
    }

    var filteredResources: [LegalResource] {
        var result = resources

        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }

        if !searchText.isEmpty {
            result = result.filter { resource in
                resource.title.localizedCaseInsensitiveContains(searchText) ||
                resource.description.localizedCaseInsensitiveContains(searchText) ||
                resource.tags.contains { $0.localizedCaseInsensitiveContains(searchText) }
            }
        }

        return result
    }

    var featuredResources: [LegalResource] {
        resources.filter { $0.isFeatured }
    }

    func resources(for category: ResourceCategory) -> [LegalResource] {
        resources.filter { $0.category == category }
    }
}
