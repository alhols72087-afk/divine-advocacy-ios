import SwiftUI
import SwiftData

struct ScriptureDetailView: View {
    @Environment(ScriptureManager.self) private var scriptureManager
    @Environment(\.modelContext) private var modelContext

    let verse: ScriptureVerse

    private var isFavorite: Bool {
        scriptureManager.isFavorite(verseID: verse.id, context: modelContext)
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: DesignTokens.Spacing.lg) {
                Text(verse.categoryEnum.rawValue.uppercased())
                    .font(DesignTokens.Typography.label())
                    .foregroundStyle(DesignTokens.Colors.gold)
                    .tracking(1.2)

                Text(verse.theme)
                    .font(DesignTokens.Typography.serifTitle(30))
                    .foregroundStyle(DesignTokens.Colors.navy)

                Text(verse.text)
                    .font(DesignTokens.Typography.serifBody(20))
                    .foregroundStyle(DesignTokens.Colors.textPrimary)
                    .lineSpacing(6)

                Text(verse.reference)
                    .font(DesignTokens.Typography.body().weight(.semibold))
                    .foregroundStyle(DesignTokens.Colors.textSecondary)

                ShareLink(item: shareText) {
                    Label("Share Verse", systemImage: "square.and.arrow.up")
                        .font(DesignTokens.Typography.body().weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(DesignTokens.Colors.goldLight)
                        .foregroundStyle(DesignTokens.Colors.navy)
                        .clipShape(RoundedRectangle(cornerRadius: DesignTokens.Radius.md))
                }
            }
            .padding(DesignTokens.Spacing.lg)
        }
        .background(DesignTokens.Colors.cream.ignoresSafeArea())
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button {
                    scriptureManager.toggleFavorite(verseID: verse.id, context: modelContext)
                } label: {
                    Image(systemName: isFavorite ? "star.fill" : "star")
                        .foregroundStyle(DesignTokens.Colors.gold)
                }
                .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")
            }
        }
    }

    private var shareText: String {
        "\"\(verse.text)\" — \(verse.reference)"
    }
}

#Preview {
    NavigationStack {
        ScriptureDetailView(verse: ScriptureVerse(
            id: "preview",
            reference: "Romans 8:34",
            text: "Who is he that condemneth? It is Christ that died, yea rather, that is risen again, who is even at the right hand of God, who also maketh intercession for us.",
            category: "Intercession",
            theme: "Christ Intercedes"
        ))
    }
    .environment(ScriptureManager())
    .modelContainer(for: FavoriteVerse.self, inMemory: true)
}
