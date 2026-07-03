import SwiftUI

struct NewCaseView: View {
    @EnvironmentObject var caseManager: CaseManager
    @Environment(\.dismiss) var dismiss

    @State private var title = ""
    @State private var description = ""
    @State private var clientName = ""
    @State private var selectedType: CaseType = .employment
    @State private var selectedPriority: AdvocacyCase.Priority = .medium

    var isFormValid: Bool {
        !title.trimmingCharacters(in: .whitespaces).isEmpty &&
        !description.trimmingCharacters(in: .whitespaces).isEmpty &&
        !clientName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    LabeledTextField(label: "Case Title", placeholder: "e.g. Wrongful Termination", text: $title)
                    LabeledTextField(label: "Client Name", placeholder: "Full name", text: $clientName)
                } header: {
                    Text("Case Information")
                }

                Section {
                    Picker("Case Type", selection: $selectedType) {
                        ForEach(CaseType.allCases, id: \.self) { type in
                            Text(type.rawValue).tag(type)
                        }
                    }

                    Picker("Priority Level", selection: $selectedPriority) {
                        ForEach(AdvocacyCase.Priority.allCases, id: \.self) { priority in
                            Label(priority.rawValue, systemImage: priorityIcon(priority)).tag(priority)
                        }
                    }
                } header: {
                    Text("Classification")
                }

                Section {
                    TextEditor(text: $description)
                        .frame(minHeight: 120)
                } header: {
                    Text("Description")
                } footer: {
                    Text("Summarize the key facts, relevant dates, and what outcome is being sought.")
                }
            }
            .navigationTitle("New Case")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                        .tint(.secondary)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Create") { createCase() }
                        .disabled(!isFormValid)
                        .tint(Color(red: 0.102, green: 0.153, blue: 0.267))
                        .fontWeight(.semibold)
                }
            }
        }
    }

    private func priorityIcon(_ priority: AdvocacyCase.Priority) -> String {
        switch priority {
        case .low: return "arrow.down.circle"
        case .medium: return "minus.circle"
        case .high: return "arrow.up.circle"
        case .urgent: return "exclamationmark.circle.fill"
        }
    }

    private func createCase() {
        let newCase = AdvocacyCase(
            title: title.trimmingCharacters(in: .whitespaces),
            description: description.trimmingCharacters(in: .whitespaces),
            type: selectedType,
            clientName: clientName.trimmingCharacters(in: .whitespaces),
            priority: selectedPriority
        )
        caseManager.addCase(newCase)
        dismiss()
    }
}

struct LabeledTextField: View {
    let label: String
    let placeholder: String
    @Binding var text: String

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            TextField(label, text: $text, prompt: Text(placeholder).foregroundColor(Color(UIColor.tertiaryLabel)))
        }
    }
}

#Preview {
    NewCaseView()
        .environmentObject(CaseManager.shared)
}
