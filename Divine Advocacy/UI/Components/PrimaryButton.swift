import SwiftUI

struct PrimaryButton: View {
    let title: String
    var icon: String?
    var isLoading: Bool = false
    var isDestructive: Bool = false
    let action: () -> Void

    private var backgroundColor: Color {
        isDestructive ? .red : Color(red: 0.102, green: 0.153, blue: 0.267)
    }

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isLoading {
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .white))
                        .scaleEffect(0.85)
                } else if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .semibold))
                }
                Text(isLoading ? "Please wait..." : title)
                    .font(.system(size: 16, weight: .semibold))
            }
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 15)
            .background(backgroundColor)
            .clipShape(RoundedRectangle(cornerRadius: 13))
        }
        .disabled(isLoading)
        .opacity(isLoading ? 0.7 : 1.0)
    }
}

struct SecondaryButton: View {
    let title: String
    var icon: String?
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon {
                    Image(systemName: icon)
                        .font(.system(size: 16))
                }
                Text(title)
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(Color(red: 0.102, green: 0.153, blue: 0.267))
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .background(Color(red: 0.102, green: 0.153, blue: 0.267).opacity(0.08))
            .clipShape(RoundedRectangle(cornerRadius: 13))
        }
    }
}

#Preview {
    VStack(spacing: 12) {
        PrimaryButton(title: "Get Started", icon: "arrow.right") {}
        PrimaryButton(title: "Loading...", isLoading: true) {}
        SecondaryButton(title: "Cancel") {}
    }
    .padding()
}
