import SwiftUI

@main
struct DivineAdvocacyApp: App {
    @StateObject private var authManager = AuthManager.shared
    @StateObject private var caseManager = CaseManager.shared
    @StateObject private var resourceManager = ResourceManager.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authManager)
                .environmentObject(caseManager)
                .environmentObject(resourceManager)
        }
    }
}

struct RootView: View {
    @EnvironmentObject var authManager: AuthManager

    var body: some View {
        Group {
            if authManager.isAuthenticated {
                ContentView()
            } else {
                OnboardingView()
            }
        }
        .animation(.easeInOut(duration: 0.35), value: authManager.isAuthenticated)
    }
}
