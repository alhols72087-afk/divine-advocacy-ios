import SwiftUI

struct DAEmptyState: View {
    let icon: String
    let title: String
    let message: String

    var body: some View {
        VStack(spacing: DesignTokens.Spacing.md) {
            Image(systemName: icon)
                .font(.system(size: 44))
                .foregroundStyle(DesignTokens.Colors.gold)

            Text(title)
                .font(DesignTokens.Typography.serifTitle(22))
                .foregroundStyle(DesignTokens.Colors.textPrimary)

            Text(message)
                .font(DesignTokens.Typography.body())
                .foregroundStyle(DesignTokens.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .padding(DesignTokens.Spacing.xl)
        .frame(maxWidth: .infinity)
    }
}
