import SwiftUI
import SwiftData

struct ScriptureView: View {
    @Environment(ScriptureManager.self) private var scriptureManager
    @Environment(\.modelContext) private var modelContext

    @State private var selectedCategory: ScriptureCategory?
    @State private var showFavoritesOnly = false

    private var displayedVerses: [ScriptureVerse] {
        if showFavoritesOnly {
            return scriptureManager.favoriteVerses(context: modelContext)
        }
        if let selectedCategory {
            return scriptureManager.verses(for: selectedCategory)
        }
        return scriptureManager.verses
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: DesignTokens.Spacing.md) {
                    categoryChips

                    if let loadError = scriptureManager.loadError {
                        Text(loadError)
                            .font(DesignTokens.Typography.caption())
                            .foregroundStyle(.orange)
                            .padding(.horizontal, DesignTokens.Spacing.md)
                    }

                    if displayedVerses.isEmpty {
                        DAEmptyState(
                            icon: showFavoritesOnly ? "star" : "book",
                            title: showFavoritesOnly ? "No favorites" : "No verses",
                            message: showFavoritesOnly
                                ? "Tap the star on any verse to save it here."
                                : "Scripture library is loading."
                        )
                    } else {
                        LazyVStack(spacing: DesignTokens.Spacing.md) {
                            ForEach(displayedVerses) { verse in
                                NavigationLink(value: verse) {
                                    DACard {
                                        DAScriptureCard(verse: verse)
                                    }
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, DesignTokens.Spacing.md)
                    }
                }
                .padding(.vertical, DesignTokens.Spacing.md)
            }
            .background(DesignTokens.Colors.cream.ignoresSafeArea())
            .navigationTitle("Scripture")
            .navigationDestination(for: ScriptureVerse.self) { verse in
                ScriptureDetailView(verse: verse)
            }
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button {
                        showFavoritesOnly.toggle()
                        if showFavoritesOnly { selectedCategory = nil }
                    } label: {
                        Image(systemName: showFavoritesOnly ? "star.fill" : "star")
                            .foregroundStyle(showFavoritesOnly ? DesignTokens.Colors.gold : DesignTokens.Colors.navy)
                    }
                    .accessibilityLabel(showFavoritesOnly ? "Show all verses" : "Show favorites")
                }
            }
        }
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: DesignTokens.Spacing.sm) {
                categoryChip(title: "All", category: nil, isSelected: selectedCategory == nil && !showFavoritesOnly)
                ForEach(ScriptureCategory.allCases) { category in
                    categoryChip(title: category.rawValue, category: category, isSelected: selectedCategory == category)
                }
            }
            .padding(.horizontal, DesignTokens.Spacing.md)
        }
    }

    private func categoryChip(title: String, category: ScriptureCategory?, isSelected: Bool) -> some View {
        Button {
            showFavoritesOnly = false
            selectedCategory = category
        } label: {
            Text(title)
                .font(DesignTokens.Typography.caption())
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(isSelected ? DesignTokens.Colors.navy : DesignTokens.Colors.creamDark)
                .foregroundStyle(isSelected ? DesignTokens.Colors.cream : DesignTokens.Colors.textPrimary)
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    ScriptureView()
        .environment(ScriptureManager())
        .modelContainer(for: FavoriteVerse.self, inMemory: true)
}
