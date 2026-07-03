import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authManager: AuthManager
    @EnvironmentObject var caseManager: CaseManager
    @State private var showEditProfile = false
    @State private var showSignOutAlert = false

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 22) {
                    profileCard
                    statsRow
                    accountSection
                    appSection
                    signOutButton
                }
                .padding(.bottom, 40)
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Profile")
            .sheet(isPresented: $showEditProfile) {
                EditProfileView()
                    .environmentObject(authManager)
            }
            .alert("Sign Out", isPresented: $showSignOutAlert) {
                Button("Cancel", role: .cancel) {}
                Button("Sign Out", role: .destructive) {
                    authManager.signOut()
                }
            } message: {
                Text("Are you sure you want to sign out of Divine Advocacy?")
            }
        }
    }

    // MARK: - Sections

    private var profileCard: some View {
        VStack(spacing: 14) {
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Color(red: 0.102, green: 0.153, blue: 0.267), Color(red: 0.157, green: 0.208, blue: 0.350)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 90, height: 90)

                Text(authManager.currentUser?.avatarInitials ?? "?")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundColor(.white)
            }

            VStack(spacing: 5) {
                Text(authManager.currentUser?.name ?? "Unknown")
                    .font(.system(size: 22, weight: .bold))

                Text(authManager.currentUser?.email ?? "")
                    .font(.system(size: 15))
                    .foregroundColor(Color(UIColor.secondaryLabel))

                Text(authManager.currentUser?.organization ?? "")
                    .font(.system(size: 14))
                    .foregroundColor(Color(UIColor.secondaryLabel))

                if let role = authManager.currentUser?.role {
                    Text(role.rawValue)
                        .font(.system(size: 12, weight: .semibold))
                        .foregroundColor(Color(red: 0.102, green: 0.153, blue: 0.267))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 5)
                        .background(Color(red: 0.102, green: 0.153, blue: 0.267).opacity(0.09))
                        .clipShape(Capsule())
                }
            }

            Button { showEditProfile = true } label: {
                Text("Edit Profile")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundColor(Color(red: 0.102, green: 0.153, blue: 0.267))
                    .padding(.horizontal, 20)
                    .padding(.vertical, 8)
                    .background(Color(red: 0.102, green: 0.153, blue: 0.267).opacity(0.09))
                    .clipShape(RoundedRectangle(cornerRadius: 8))
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .padding(.horizontal, 16)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }

    private var statsRow: some View {
        HStack(spacing: 0) {
            ProfileStatCell(value: "\(caseManager.cases.count)", label: "Total Cases")
            divider
            ProfileStatCell(value: "\(caseManager.activeCasesCount)", label: "Active")
            divider
            ProfileStatCell(value: "\(caseManager.resolvedCasesCount)", label: "Resolved")
        }
        .padding(.vertical, 18)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16))
        .padding(.horizontal, 16)
    }

    private var divider: some View {
        Rectangle()
            .fill(Color(UIColor.separator))
            .frame(width: 1, height: 36)
    }

    private var accountSection: some View {
        SettingsSection(title: "Account") {
            SettingsRow(icon: "person.fill", label: "Edit Profile", color: .blue) {
                showEditProfile = true
            }
            SettingsRow(icon: "bell.fill", label: "Notifications", color: .orange)
            SettingsRow(icon: "lock.fill", label: "Privacy & Security", color: .green)
        }
    }

    private var appSection: some View {
        SettingsSection(title: "App") {
            SettingsRow(icon: "questionmark.circle.fill", label: "Help & Support", color: .purple)
            SettingsRow(icon: "star.fill", label: "Rate the App", color: Color(red: 0.788, green: 0.663, blue: 0.431))
            SettingsRow(icon: "info.circle.fill", label: "About Divine Advocacy", color: Color(UIColor.systemGray2))
        }
    }

    private var signOutButton: some View {
        Button { showSignOutAlert = true } label: {
            HStack(spacing: 10) {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                Text("Sign Out")
                    .font(.system(size: 16, weight: .medium))
            }
            .foregroundColor(.red)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding(.horizontal, 16)
    }
}

// MARK: - Supporting Views

struct ProfileStatCell: View {
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 24, weight: .bold))
            Text(label)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(Color(UIColor.secondaryLabel))
        }
        .frame(maxWidth: .infinity)
    }
}

struct SettingsSection<Content: View>: View {
    let title: String
    let content: Content

    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(title.uppercased())
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
                .padding(.horizontal, 20)
                .padding(.bottom, 8)

            VStack(spacing: 0) {
                content
            }
            .background(Color(UIColor.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .padding(.horizontal, 16)
        }
    }
}

struct SettingsRow: View {
    let icon: String
    let label: String
    let color: Color
    var action: (() -> Void)?

    var body: some View {
        Button(action: action ?? {}) {
            HStack(spacing: 13) {
                Image(systemName: icon)
                    .font(.system(size: 14))
                    .foregroundColor(.white)
                    .frame(width: 30, height: 30)
                    .background(color)
                    .clipShape(RoundedRectangle(cornerRadius: 7))

                Text(label)
                    .font(.system(size: 16))
                    .foregroundColor(Color(UIColor.label))

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.system(size: 12))
                    .foregroundColor(Color(UIColor.tertiaryLabel))
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 13)
        }
        .overlay(alignment: .bottom) {
            Divider()
                .padding(.leading, 58)
        }
    }
}

// MARK: - Edit Profile Sheet

struct EditProfileView: View {
    @EnvironmentObject var authManager: AuthManager
    @Environment(\.dismiss) var dismiss

    @State private var name = ""
    @State private var phone = ""
    @State private var bio = ""

    var body: some View {
        NavigationStack {
            Form {
                Section("Personal Info") {
                    TextField("Full Name", text: $name)
                    TextField("Phone Number", text: $phone)
                        .keyboardType(.phonePad)
                }
                Section("Bio") {
                    TextEditor(text: $bio)
                        .frame(minHeight: 80)
                }
            }
            .navigationTitle("Edit Profile")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        authManager.updateProfile(name: name, phone: phone, bio: bio)
                        dismiss()
                    }
                    .fontWeight(.semibold)
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .onAppear {
                name = authManager.currentUser?.name ?? ""
                phone = authManager.currentUser?.phone ?? ""
                bio = authManager.currentUser?.bio ?? ""
            }
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthManager.shared)
        .environmentObject(CaseManager.shared)
}
