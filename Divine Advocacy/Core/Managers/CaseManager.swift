import Foundation
import Combine

@MainActor
class CaseManager: ObservableObject {
    @Published var cases: [AdvocacyCase] = []
    @Published var isLoading: Bool = false

    static let shared = CaseManager()

    private let storageKey = "divineAdvocacy_cases"

    private init() {
        loadCases()
    }

    private func loadCases() {
        if let data = UserDefaults.standard.data(forKey: storageKey),
           let stored = try? JSONDecoder().decode([AdvocacyCase].self, from: data) {
            cases = stored
        } else {
            cases = AdvocacyCase.sampleData
            persistCases()
        }
    }

    private func persistCases() {
        guard let data = try? JSONEncoder().encode(cases) else { return }
        UserDefaults.standard.set(data, forKey: storageKey)
    }

    func addCase(_ newCase: AdvocacyCase) {
        cases.insert(newCase, at: 0)
        persistCases()
    }

    func updateCase(_ updated: AdvocacyCase) {
        guard let index = cases.firstIndex(where: { $0.id == updated.id }) else { return }
        cases[index] = updated
        persistCases()
    }

    func deleteCase(at offsets: IndexSet) {
        cases.remove(atOffsets: offsets)
        persistCases()
    }

    func cases(withStatus status: CaseStatus) -> [AdvocacyCase] {
        cases.filter { $0.status == status }
    }

    var activeCasesCount: Int {
        cases.filter { $0.status == .active }.count
    }

    var pendingCasesCount: Int {
        cases.filter { $0.status == .pending }.count
    }

    var resolvedCasesCount: Int {
        cases.filter { $0.status == .resolved }.count
    }
}
