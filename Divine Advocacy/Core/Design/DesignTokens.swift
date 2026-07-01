import SwiftUI

enum DesignTokens {
    enum Colors {
        static let navy = Color(red: 0.10, green: 0.14, blue: 0.26)
        static let navyLight = Color(red: 0.16, green: 0.22, blue: 0.36)
        static let gold = Color(red: 0.79, green: 0.66, blue: 0.38)
        static let goldLight = Color(red: 0.90, green: 0.82, blue: 0.62)
        static let cream = Color(red: 0.98, green: 0.96, blue: 0.93)
        static let creamDark = Color(red: 0.94, green: 0.91, blue: 0.86)
        static let textPrimary = Color(red: 0.12, green: 0.12, blue: 0.14)
        static let textSecondary = Color(red: 0.45, green: 0.45, blue: 0.50)
        static let success = Color(red: 0.30, green: 0.62, blue: 0.45)
        static let cardBackground = Color.white.opacity(0.95)
    }

    enum Typography {
        static func serifTitle(_ size: CGFloat = 28) -> Font {
            .system(size: size, weight: .semibold, design: .serif)
        }

        static func serifBody(_ size: CGFloat = 17) -> Font {
            .system(size: size, weight: .regular, design: .serif)
        }

        static func body(_ size: CGFloat = 16) -> Font {
            .system(size: size, weight: .regular, design: .default)
        }

        static func caption(_ size: CGFloat = 13) -> Font {
            .system(size: size, weight: .medium, design: .default)
        }

        static func label(_ size: CGFloat = 12) -> Font {
            .system(size: size, weight: .semibold, design: .default)
        }
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
    }

    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
    }
}
