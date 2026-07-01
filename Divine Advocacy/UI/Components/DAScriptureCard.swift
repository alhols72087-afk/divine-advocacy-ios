import SwiftUI

struct DAScriptureCard: View {
    let verse: ScriptureVerse
    var showTheme: Bool = true

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            if showTheme {
                Text(verse.theme.uppercased())
                    .font(DesignTokens.Typography.label())
                    .foregroundStyle(DesignTokens.Colors.gold)
                    .tracking(1.2)
            }

            Text(verse.text)
                .font(DesignTokens.Typography.serifBody())
                .foregroundStyle(DesignTokens.Colors.textPrimary)
                .fixedSize(horizontal: false, vertical: true)

            Text(verse.reference)
                .font(DesignTokens.Typography.caption())
                .foregroundStyle(DesignTokens.Colors.textSecondary)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(verse.text). \(verse.reference)")
    }
}
