import SwiftUI

struct ResourcesView: View {
    @EnvironmentObject var resourceManager: ResourceManager

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    if !resourceManager.filteredResources.isEmpty {
                        featuredSection
                        byCategory
                    } else {
                        emptyState
                    }
                }
                .padding(.bottom, 32)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Resources")
            .searchable(text: $resourceManager.searchText, prompt: "Search guides, templates...")
        }
    }

    // MARK: - Sections

    private var featuredSection: some View {
        Group {
            if !resourceManager.featuredResources.isEmpty && resourceManager.searchText.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    SectionHeader(title: "Featured")

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 14) {
                            ForEach(resourceManager.featuredResources) { resource in
                                FeaturedResourceCard(resource: resource)
                            }
                        }
                        .padding(.horizontal, 16)
                    }
                }
            }
        }
    }

    private var byCategory: some View {
        ForEach(ResourceCategory.allCases, id: \.self) { category in
            let items = resourceManager.filteredResources.filter { $0.category == category }
            if !items.isEmpty {
                VStack(alignment: .leading, spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: category.icon)
                            .font(.system(size: 14))
                            .foregroundColor(Color(red: 0.788, green: 0.663, blue: 0.431))
                        SectionHeader(title: category.rawValue)
                    }

                    VStack(spacing: 10) {
                        ForEach(items) { resource in
                            ResourceRowCard(resource: resource)
                        }
                    }
                    .padding(.horizontal, 16)
                }
            }
        }
    }

    private var emptyState: some View {
        VStack(spacing: 14) {
            Spacer().frame(height: 60)
            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundColor(Color(UIColor.tertiaryLabel))
            Text("No results for "\(resourceManager.searchText)"")
                .font(.system(size: 17, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
            Text("Try different keywords or browse by category.")
                .font(.system(size: 15))
                .foregroundColor(Color(UIColor.tertiaryLabel))
                .multilineTextAlignment(.center)
        }
        .padding(.horizontal, 32)
    }
}

struct FeaturedResourceCard: View {
    let resource: LegalResource

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color(red: 0.102, green: 0.153, blue: 0.267))
                    .frame(height: 80)

                Image(systemName: resource.category.icon)
                    .font(.system(size: 34))
                    .foregroundColor(Color(red: 0.788, green: 0.663, blue: 0.431))
                    .symbolRenderingMode(.hierarchical)
            }

            Text(resource.title)
                .font(.system(size: 15, weight: .semibold))
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
                .foregroundColor(Color(UIColor.label))

            HStack(spacing: 6) {
                ForEach(resource.tags.prefix(2), id: \.self) { tag in
                    Text(tag)
                        .font(.system(size: 11))
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(Color(UIColor.tertiarySystemFill))
                        .clipShape(RoundedRectangle(cornerRadius: 5))
                }
            }

            HStack(spacing: 4) {
                Image(systemName: "clock")
                    .font(.system(size: 11))
                Text("\(resource.readTimeMinutes) min read")
                    .font(.system(size: 12))
            }
            .foregroundColor(Color(UIColor.secondaryLabel))
        }
        .padding(16)
        .frame(width: 230)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
    }
}

struct ResourceRowCard: View {
    let resource: LegalResource

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: resource.category.icon)
                .font(.system(size: 18))
                .foregroundColor(Color(red: 0.788, green: 0.663, blue: 0.431))
                .frame(width: 44, height: 44)
                .background(Color(red: 0.102, green: 0.153, blue: 0.267))
                .clipShape(RoundedRectangle(cornerRadius: 11))

            VStack(alignment: .leading, spacing: 4) {
                Text(resource.title)
                    .font(.system(size: 15, weight: .semibold))
                    .lineLimit(1)
                    .foregroundColor(Color(UIColor.label))

                Text(resource.description)
                    .font(.system(size: 13))
                    .foregroundColor(Color(UIColor.secondaryLabel))
                    .lineLimit(1)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Image(systemName: "chevron.right")
                    .font(.system(size: 11))
                    .foregroundColor(Color(UIColor.tertiaryLabel))

                Text("\(resource.readTimeMinutes)m")
                    .font(.system(size: 11))
                    .foregroundColor(Color(UIColor.tertiaryLabel))
            }
        }
        .padding(14)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    ResourcesView()
        .environmentObject(ResourceManager.shared)
}
