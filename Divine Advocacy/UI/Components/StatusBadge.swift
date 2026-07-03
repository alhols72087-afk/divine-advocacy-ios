import SwiftUI

struct StatusBadge: View {
    let status: CaseStatus

    var badgeColor: Color {
        switch status {
        case .new: return .blue
        case .active: return .green
        case .pending: return .orange
        case .resolved: return Color(red: 0.6, green: 0.3, blue: 0.8)
        case .closed: return .gray
        }
    }

    var body: some View {
        Text(status.rawValue)
            .font(.system(size: 11, weight: .semibold))
            .foregroundColor(badgeColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(badgeColor.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 6))
    }
}

#Preview {
    HStack(spacing: 8) {
        ForEach(CaseStatus.allCases, id: \.self) { status in
            StatusBadge(status: status)
        }
    }
    .padding()
}
