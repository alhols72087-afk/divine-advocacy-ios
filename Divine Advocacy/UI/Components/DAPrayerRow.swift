import SwiftUI

struct DAPrayerRow: View {
    let prayer: PrayerRequest

    var body: some View {
        HStack(alignment: .top, spacing: DesignTokens.Spacing.md) {
            Image(systemName: prayer.category.iconName)
                .font(.title3)
                .foregroundStyle(prayer.isAnswered ? DesignTokens.Colors.success : DesignTokens.Colors.gold)
                .frame(width: 28)

            VStack(alignment: .leading, spacing: DesignTokens.Spacing.xs) {
                HStack {
                    Text(prayer.title)
                        .font(DesignTokens.Typography.body().weight(.semibold))
                        .foregroundStyle(DesignTokens.Colors.textPrimary)
                        .strikethrough(prayer.isAnswered, color: DesignTokens.Colors.textSecondary)

                    Spacer()

                    if prayer.isAnswered {
                        Text("Answered")
                            .font(DesignTokens.Typography.label())
                            .foregroundStyle(DesignTokens.Colors.success)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(DesignTokens.Colors.success.opacity(0.12))
                            .clipShape(Capsule())
                    }
                }

                if !prayer.details.isEmpty {
                    Text(prayer.details)
                        .font(DesignTokens.Typography.caption())
                        .foregroundStyle(DesignTokens.Colors.textSecondary)
                        .lineLimit(2)
                }

                Text(prayer.category.rawValue)
                    .font(DesignTokens.Typography.label())
                    .foregroundStyle(DesignTokens.Colors.gold)
            }
        }
        .padding(.vertical, DesignTokens.Spacing.xs)
        .accessibilityElement(children: .combine)
    }
}
