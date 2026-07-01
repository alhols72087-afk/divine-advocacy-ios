import SwiftUI

struct HomeView: View {
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var caseManager: CaseManager
    @EnvironmentObject var resourceManager: ResourceManager
    @State private var showNotifications = false

    private let navyBlue = Color(red: 0.102, green: 0.153, blue: 0.267)
    private let goldAccent = Color(red: 0.788, green: 0.663, blue: 0.431)

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    headerSection
                    statsSection
                    recentCasesSection
                    featuredResourcesSection
                }
                .padding(.bottom, 32)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationBarHidden(true)
            .sheet(isPresented: $showNotifications) {
                NotificationsView()
            }
        }
    }

    // MARK: - Sections

    private var headerSection: some View {
        ZStack(alignment: .bottomLeading) {
            LinearGradient(
                colors: [navyBlue, navyBlue.opacity(0.85)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea(edges: .top)

            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 5) {
                    Text("Good \(timeOfDayGreeting)")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))

                    Text(authManager.currentUser?.name.components(separatedBy: " ").first ?? "Advocate")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)
                }

                Spacer()

                Button { showNotifications = true } label: {
                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "bell.fill")
                            .font(.system(size: 22))
                            .foregroundColor(.white)

                        Circle()
                            .fill(goldAccent)
                            .frame(width: 9, height: 9)
                            .offset(x: 1, y: -1)
                    }
                }
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 22)
            .padding(.top, 16)
        }
        .frame(height: 140)
    }

    private var statsSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Overview")

            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 12) {
                HomeStatCard(value: "\(caseManager.activeCasesCount)", label: "Active", icon: "briefcase.fill", color: .green)
                HomeStatCard(value: "\(caseManager.pendingCasesCount)", label: "Pending", icon: "clock.fill", color: .orange)
                HomeStatCard(value: "\(caseManager.resolvedCasesCount)", label: "Resolved", icon: "checkmark.seal.fill", color: goldAccent)
            }
            .padding(.horizontal, 16)
        }
    }

    private var recentCasesSection: some View {
        VStack(spacing: 0) {
            HStack {
                SectionHeader(title: "Recent Cases")
                Spacer()
                NavigationLink {
                    CasesView()
                        .environmentObject(caseManager)
                } label: {
                    Text("See All")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(navyBlue)
                }
                .padding(.trailing, 16)
            }
            .padding(.bottom, 12)

            VStack(spacing: 10) {
                ForEach(caseManager.cases.prefix(3)) { advocacyCase in
                    NavigationLink {
                        CaseDetailView(advocacyCase: advocacyCase)
                            .environmentObject(caseManager)
                    } label: {
                        CaseSummaryRow(advocacyCase: advocacyCase)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
            }
            .padding(.horizontal, 16)
        }
    }

    private var featuredResourcesSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            SectionHeader(title: "Featured Resources")

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(resourceManager.featuredResources) { resource in
                        HomeFeaturedResourceCard(resource: resource)
                    }
                }
                .padding(.horizontal, 16)
            }
        }
    }

    private var timeOfDayGreeting: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "Morning"
        case 12..<17: return "Afternoon"
        default: return "Evening"
        }
    }
}

// MARK: - Supporting Views

struct HomeStatCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 9) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(color)

            Text(value)
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(Color(UIColor.label))

            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(UIColor.secondaryLabel))
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

struct CaseSummaryRow: View {
    let advocacyCase: AdvocacyCase

    var body: some View {
        HStack(spacing: 13) {
            Image(systemName: caseTypeIcon(advocacyCase.type))
                .font(.system(size: 18))
                .foregroundColor(Color(red: 0.102, green: 0.153, blue: 0.267))
                .frame(width: 44, height: 44)
                .background(Color(red: 0.102, green: 0.153, blue: 0.267).opacity(0.09))
                .clipShape(RoundedRectangle(cornerRadius: 11))

            VStack(alignment: .leading, spacing: 3) {
                Text(advocacyCase.title)
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundColor(Color(UIColor.label))
                    .lineLimit(1)

                Text(advocacyCase.clientName)
                    .font(.system(size: 13))
                    .foregroundColor(Color(UIColor.secondaryLabel))
            }

            Spacer()

            StatusBadge(status: advocacyCase.status)
        }
        .padding(14)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    func caseTypeIcon(_ type: CaseType) -> String {
        switch type {
        case .employment: return "person.crop.rectangle.stack"
        case .housing: return "house.fill"
        case .immigration: return "airplane"
        case .familyLaw: return "figure.2.and.child.holdinghands"
        case .civilRights: return "hand.raised.fill"
        case .consumerRights: return "cart.fill"
        case .other: return "doc.fill"
        }
    }
}

struct HomeFeaturedResourceCard: View {
    let resource: LegalResource

    var body: some View {
        VStack(alignment: .leading, spacing: 11) {
            HStack {
                Image(systemName: resource.category.icon)
                    .font(.system(size: 20))
                    .foregroundColor(Color(red: 0.788, green: 0.663, blue: 0.431))
                    .frame(width: 44, height: 44)
                    .background(Color(red: 0.102, green: 0.153, blue: 0.267))
                    .clipShape(RoundedRectangle(cornerRadius: 11))

                Spacer()

                Image(systemName: "arrow.up.right")
                    .font(.system(size: 11))
                    .foregroundColor(Color(UIColor.tertiaryLabel))
            }

            Text(resource.title)
                .font(.system(size: 15, weight: .semibold))
                .foregroundColor(Color(UIColor.label))
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)

            HStack(spacing: 4) {
                Image(systemName: "clock")
                    .font(.system(size: 11))
                Text("\(resource.readTimeMinutes) min")
                    .font(.system(size: 12))
            }
            .foregroundColor(Color(UIColor.secondaryLabel))
        }
        .padding(16)
        .frame(width: 200)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

// MARK: - Notifications Sheet

struct NotificationsView: View {
    @Environment(\.dismiss) var dismiss

    let notifications = AppNotification.sampleData

    var body: some View {
        NavigationStack {
            List(notifications) { notification in
                HStack(spacing: 13) {
                    Image(systemName: notification.type.icon)
                        .font(.system(size: 18))
                        .foregroundColor(.white)
                        .frame(width: 40, height: 40)
                        .background(notification.isRead ? Color.gray : Color(red: 0.102, green: 0.153, blue: 0.267))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    VStack(alignment: .leading, spacing: 3) {
                        Text(notification.title)
                            .font(.system(size: 15, weight: notification.isRead ? .regular : .semibold))
                        Text(notification.message)
                            .font(.system(size: 13))
                            .foregroundColor(Color(UIColor.secondaryLabel))
                            .lineLimit(2)
                    }
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(AuthManager.shared)
        .environmentObject(CaseManager.shared)
        .environmentObject(ResourceManager.shared)
}
