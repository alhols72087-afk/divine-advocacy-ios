import SwiftUI

struct OnboardingView: View {
    @State private var currentPage = 0
    @State private var showLogin = false

    let pages: [OnboardingPage] = [
        OnboardingPage(
            systemImage: "hand.raised.fill",
            title: "Your Rights,\nOur Mission",
            description: "Divine Advocacy connects individuals with the legal support and resources they need to stand up for justice.",
            gradientColors: [Color(red: 0.102, green: 0.153, blue: 0.267), Color(red: 0.118, green: 0.180, blue: 0.318)]
        ),
        OnboardingPage(
            systemImage: "briefcase.fill",
            title: "Manage Your\nCases",
            description: "Track all your advocacy cases in one place. Stay informed about progress, deadlines, and next steps.",
            gradientColors: [Color(red: 0.118, green: 0.180, blue: 0.290), Color(red: 0.157, green: 0.208, blue: 0.350)]
        ),
        OnboardingPage(
            systemImage: "books.vertical.fill",
            title: "Access Legal\nResources",
            description: "Browse expert guides, document templates, and articles to understand your rights and navigate legal challenges.",
            gradientColors: [Color(red: 0.137, green: 0.196, blue: 0.310), Color(red: 0.102, green: 0.153, blue: 0.267)]
        )
    ]

    var body: some View {
        if showLogin {
            LoginView()
        } else {
            ZStack {
                LinearGradient(
                    colors: pages[currentPage].gradientColors,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                .animation(.easeInOut(duration: 0.5), value: currentPage)

                VStack(spacing: 0) {
                    Spacer()

                    iconSection

                    Spacer()

                    textSection

                    Spacer()

                    bottomSection
                }
            }
        }
    }

    private var iconSection: some View {
        ZStack {
            Circle()
                .fill(Color.white.opacity(0.1))
                .frame(width: 180, height: 180)

            Circle()
                .fill(Color.white.opacity(0.07))
                .frame(width: 220, height: 220)

            Image(systemName: pages[currentPage].systemImage)
                .font(.system(size: 76, weight: .semibold))
                .foregroundColor(.white)
                .symbolRenderingMode(.hierarchical)
        }
        .animation(.spring(duration: 0.4), value: currentPage)
    }

    private var textSection: some View {
        VStack(spacing: 16) {
            Text(pages[currentPage].title)
                .font(.system(size: 36, weight: .bold))
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 32)

            Text(pages[currentPage].description)
                .font(.system(size: 17, weight: .regular))
                .foregroundColor(.white.opacity(0.82))
                .multilineTextAlignment(.center)
                .lineSpacing(5)
                .padding(.horizontal, 40)
        }
        .animation(.easeInOut(duration: 0.3), value: currentPage)
    }

    private var bottomSection: some View {
        VStack(spacing: 20) {
            HStack(spacing: 8) {
                ForEach(0..<pages.count, id: \.self) { index in
                    Capsule()
                        .fill(currentPage == index ? Color.white : Color.white.opacity(0.35))
                        .frame(width: currentPage == index ? 28 : 8, height: 8)
                        .animation(.spring(response: 0.3), value: currentPage)
                }
            }
            .padding(.bottom, 8)

            VStack(spacing: 12) {
                Button {
                    withAnimation {
                        if currentPage < pages.count - 1 {
                            currentPage += 1
                        } else {
                            showLogin = true
                        }
                    }
                } label: {
                    Text(currentPage < pages.count - 1 ? "Continue" : "Get Started")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(pages[currentPage].gradientColors.first ?? .blue)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .background(Color.white)
                        .clipShape(RoundedRectangle(cornerRadius: 15))
                }

                if currentPage < pages.count - 1 {
                    Button("Skip to sign in") {
                        showLogin = true
                    }
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(.white.opacity(0.65))
                    .padding(.vertical, 4)
                }
            }
            .padding(.horizontal, 32)
            .padding(.bottom, 52)
        }
    }
}

struct OnboardingPage {
    let systemImage: String
    let title: String
    let description: String
    let gradientColors: [Color]
}

#Preview {
    OnboardingView()
}
