import SwiftUI

struct CasesView: View {
    @EnvironmentObject var caseManager: CaseManager
    @State private var selectedStatus: CaseStatus?
    @State private var showNewCase = false
    @State private var searchText = ""

    var filteredCases: [AdvocacyCase] {
        var result = caseManager.cases

        if let status = selectedStatus {
            result = result.filter { $0.status == status }
        }

        if !searchText.isEmpty {
            result = result.filter {
                $0.title.localizedCaseInsensitiveContains(searchText) ||
                $0.clientName.localizedCaseInsensitiveContains(searchText) ||
                $0.type.rawValue.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                filterBar

                Divider()

                if filteredCases.isEmpty {
                    emptyState
                } else {
                    caseList
                }
            }
            .background(Color(UIColor.systemGroupedBackground))
            .navigationTitle("Cases")
            .searchable(text: $searchText, prompt: "Search cases or clients")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button { showNewCase = true } label: {
                        Image(systemName: "plus")
                            .fontWeight(.semibold)
                    }
                    .tint(Color(red: 0.102, green: 0.153, blue: 0.267))
                }
            }
            .sheet(isPresented: $showNewCase) {
                NewCaseView()
                    .environmentObject(caseManager)
            }
        }
    }

    private var filterBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                StatusFilterPill(title: "All", isSelected: selectedStatus == nil) {
                    selectedStatus = nil
                }

                ForEach(CaseStatus.allCases, id: \.self) { status in
                    StatusFilterPill(
                        title: status.rawValue,
                        isSelected: selectedStatus == status
                    ) {
                        selectedStatus = (selectedStatus == status) ? nil : status
                    }
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 11)
        }
        .background(Color(UIColor.systemBackground))
    }

    private var emptyState: some View {
        VStack(spacing: 14) {
            Spacer()
            Image(systemName: "briefcase")
                .font(.system(size: 52))
                .foregroundColor(Color(UIColor.tertiaryLabel))
            Text("No cases found")
                .font(.system(size: 18, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
            Text("Try a different filter or search term.")
                .font(.system(size: 15))
                .foregroundColor(Color(UIColor.tertiaryLabel))
            Spacer()
        }
    }

    private var caseList: some View {
        List {
            ForEach(filteredCases) { advocacyCase in
                NavigationLink {
                    CaseDetailView(advocacyCase: advocacyCase)
                        .environmentObject(caseManager)
                } label: {
                    CaseListRow(advocacyCase: advocacyCase)
                }
                .listRowBackground(Color(UIColor.secondarySystemGroupedBackground))
                .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                .listRowSeparator(.hidden)
            }
            .onDelete { caseManager.deleteCase(at: $0) }
        }
        .listStyle(.plain)
        .background(Color(UIColor.systemGroupedBackground))
    }
}

struct StatusFilterPill: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 13, weight: isSelected ? .semibold : .regular))
                .foregroundColor(isSelected ? .white : Color(UIColor.label))
                .padding(.horizontal, 15)
                .padding(.vertical, 7)
                .background(isSelected ? Color(red: 0.102, green: 0.153, blue: 0.267) : Color(UIColor.secondarySystemFill))
                .clipShape(Capsule())
        }
    }
}

struct CaseListRow: View {
    let advocacyCase: AdvocacyCase

    var body: some View {
        VStack(alignment: .leading, spacing: 9) {
            HStack {
                Text(advocacyCase.title)
                    .font(.system(size: 16, weight: .semibold))
                    .lineLimit(1)
                    .foregroundColor(Color(UIColor.label))

                Spacer()

                StatusBadge(status: advocacyCase.status)
            }

            HStack(spacing: 14) {
                Label(advocacyCase.clientName, systemImage: "person")
                    .font(.system(size: 13))
                    .foregroundColor(Color(UIColor.secondaryLabel))
                    .lineLimit(1)

                Label(advocacyCase.type.rawValue, systemImage: "tag")
                    .font(.system(size: 13))
                    .foregroundColor(Color(UIColor.secondaryLabel))
                    .lineLimit(1)
            }

            HStack(spacing: 4) {
                Image(systemName: "calendar")
                    .font(.system(size: 11))
                Text(advocacyCase.createdDate.formatted(date: .abbreviated, time: .omitted))
                    .font(.system(size: 12))
            }
            .foregroundColor(Color(UIColor.tertiaryLabel))
        }
        .padding(.vertical, 10)
        .padding(.horizontal, 14)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }
}

#Preview {
    CasesView()
        .environmentObject(CaseManager.shared)
}
