import Foundation
import Combine

@MainActor
class AuthManager: ObservableObject {
    @Published var currentUser: User?
    @Published var isAuthenticated: Bool = false
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    static let shared = AuthManager()

    private let sessionKey = "divineAdvocacy_currentUser"

    private init() {
        loadStoredSession()
    }

    private func loadStoredSession() {
        guard let data = UserDefaults.standard.data(forKey: sessionKey),
              let user = try? JSONDecoder().decode(User.self, from: data) else { return }
        currentUser = user
        isAuthenticated = true
    }

    func signIn(email: String, password: String) async {
        isLoading = true
        errorMessage = nil

        try? await Task.sleep(nanoseconds: 1_200_000_000)

        if email.lowercased() == "demo@divineadvocacy.org" && password == "demo123" {
            let user = User.sample
            currentUser = user
            isAuthenticated = true
            persistSession(user: user)
        } else {
            errorMessage = "Invalid credentials. Use demo@divineadvocacy.org / demo123"
        }

        isLoading = false
    }

    func signOut() {
        currentUser = nil
        isAuthenticated = false
        UserDefaults.standard.removeObject(forKey: sessionKey)
    }

    func updateProfile(name: String, phone: String, bio: String) {
        currentUser?.name = name
        currentUser?.phone = phone.isEmpty ? nil : phone
        currentUser?.bio = bio.isEmpty ? nil : bio
        if let user = currentUser {
            persistSession(user: user)
        }
    }

    private func persistSession(user: User) {
        guard let data = try? JSONEncoder().encode(user) else { return }
        UserDefaults.standard.set(data, forKey: sessionKey)
    }
}
