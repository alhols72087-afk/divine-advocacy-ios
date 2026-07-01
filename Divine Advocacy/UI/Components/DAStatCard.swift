import SwiftUI

struct DAStatCard: View {
    let value: String
    let label: String
    let icon: String

    var body: some View {
        VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
            Image(systemName: icon)
                .foregroundStyle(DesignTokens.Colors.gold)

            Text(value)
                .font(DesignTokens.Typography.serifTitle(24))
                .foregroundStyle(DesignTokens.Colors.textPrimary)

            Text(label)
                .font(DesignTokens.Typography.caption())
                .foregroundStyle(DesignTokens.Colors.textSecondary)
        }
        .padding(DesignTokens.Spacing.md)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(DesignTokens.Colors.cardBackground)
        .clipShape(RoundedRectangle(cornerRadius: DesignTokens.Radius.md))
    }
}
