import SwiftUI

struct ContentView: View {
    @State private var selectedTab = 0
    @EnvironmentObject var caseManager: CaseManager

    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView()
                .tabItem {
                    Label("Home", systemImage: selectedTab == 0 ? "house.fill" : "house")
                }
                .tag(0)

            CasesView()
                .tabItem {
                    Label("Cases", systemImage: selectedTab == 1 ? "briefcase.fill" : "briefcase")
                }
                .badge(caseManager.pendingCasesCount > 0 ? caseManager.pendingCasesCount : 0)
                .tag(1)

            ResourcesView()
                .tabItem {
                    Label("Resources", systemImage: selectedTab == 2 ? "books.vertical.fill" : "books.vertical")
                }
                .tag(2)

            ProfileView()
                .tabItem {
                    Label("Profile", systemImage: selectedTab == 3 ? "person.fill" : "person")
                }
                .tag(3)
        }
        .tint(Color(red: 0.102, green: 0.153, blue: 0.267))
    }
}

#Preview {
    ContentView()
        .environmentObject(AuthManager.shared)
        .environmentObject(CaseManager.shared)
        .environmentObject(ResourceManager.shared)
}
