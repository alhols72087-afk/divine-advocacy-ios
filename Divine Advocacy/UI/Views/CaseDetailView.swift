import SwiftUI

struct CaseDetailView: View {
    @EnvironmentObject var caseManager: CaseManager
    @State var advocacyCase: AdvocacyCase
    @State private var newNote = ""
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                caseHeader
                Divider()
                descriptionSection
                Divider()
                statusSection
                Divider()
                notesSection
            }
        }
        .background(Color(UIColor.systemGroupedBackground))
        .navigationTitle("Case Details")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Sections

    private var caseHeader: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack {
                StatusBadge(status: advocacyCase.status)
                Spacer()
                priorityTag
            }

            Text(advocacyCase.title)
                .font(.system(size: 24, weight: .bold))

            HStack(spacing: 20) {
                Label(advocacyCase.clientName, systemImage: "person.fill")
                Label(advocacyCase.type.rawValue, systemImage: "tag.fill")
            }
            .font(.system(size: 14))
            .foregroundColor(Color(UIColor.secondaryLabel))

            HStack(spacing: 20) {
                Label(advocacyCase.createdDate.formatted(date: .abbreviated, time: .omitted), systemImage: "calendar")
                Label("\(advocacyCase.notes.count) note\(advocacyCase.notes.count == 1 ? "" : "s")", systemImage: "note.text")
            }
            .font(.system(size: 13))
            .foregroundColor(Color(UIColor.tertiaryLabel))
        }
        .padding(20)
        .background(Color(UIColor.systemBackground))
    }

    private var priorityTag: some View {
        let color: Color = {
            switch advocacyCase.priority {
            case .low: return .green
            case .medium: return .blue
            case .high: return .orange
            case .urgent: return .red
            }
        }()

        return Text(advocacyCase.priority.rawValue)
            .font(.system(size: 11, weight: .semibold))
            .foregroundColor(color)
            .padding(.horizontal, 9)
            .padding(.vertical, 4)
            .background(color.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 6))
    }

    private var descriptionSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("Description")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
                .textCase(.uppercase)
                .padding(.horizontal, 20)
                .padding(.top, 20)

            Text(advocacyCase.description)
                .font(.system(size: 16))
                .lineSpacing(4)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
        }
        .background(Color(UIColor.systemBackground))
    }

    private var statusSection: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Update Status")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
                .textCase(.uppercase)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 8) {
                    ForEach(CaseStatus.allCases, id: \.self) { status in
                        Button {
                            advocacyCase.status = status
                            caseManager.updateCase(advocacyCase)
                        } label: {
                            Text(status.rawValue)
                                .font(.system(size: 14, weight: .medium))
                                .foregroundColor(advocacyCase.status == status ? .white : Color(UIColor.label))
                                .padding(.horizontal, 16)
                                .padding(.vertical, 9)
                                .background(advocacyCase.status == status ? Color(red: 0.102, green: 0.153, blue: 0.267) : Color(UIColor.secondarySystemFill))
                                .clipShape(Capsule())
                        }
                    }
                }
            }
        }
        .padding(20)
        .background(Color(UIColor.systemBackground))
    }

    private var notesSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text("Notes (\(advocacyCase.notes.count))")
                .font(.system(size: 12, weight: .semibold))
                .foregroundColor(Color(UIColor.secondaryLabel))
                .textCase(.uppercase)

            ForEach(advocacyCase.notes) { note in
                noteCard(note)
            }

            addNoteRow
        }
        .padding(20)
        .background(Color(UIColor.systemBackground))
    }

    private func noteCard(_ note: CaseNote) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(note.author)
                    .font(.system(size: 13, weight: .semibold))
                Spacer()
                Text(note.createdDate, style: .relative)
                    .font(.system(size: 12))
                    .foregroundColor(Color(UIColor.tertiaryLabel))
            }
            Text(note.content)
                .font(.system(size: 15))
                .lineSpacing(3)
        }
        .padding(14)
        .background(Color(UIColor.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }

    private var addNoteRow: some View {
        HStack(alignment: .bottom, spacing: 10) {
            TextField("Add a note...", text: $newNote, axis: .vertical)
                .lineLimit(1...4)
                .padding(12)
                .background(Color(UIColor.secondarySystemGroupedBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))

            if !newNote.trimmingCharacters(in: .whitespaces).isEmpty {
                Button(action: addNote) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 34))
                        .foregroundColor(Color(red: 0.102, green: 0.153, blue: 0.267))
                }
            }
        }
    }

    private func addNote() {
        let trimmed = newNote.trimmingCharacters(in: .whitespaces)
        guard !trimmed.isEmpty else { return }
        advocacyCase.notes.insert(CaseNote(content: trimmed, author: "You"), at: 0)
        caseManager.updateCase(advocacyCase)
        newNote = ""
    }
}

#Preview {
    NavigationStack {
        CaseDetailView(advocacyCase: AdvocacyCase.sampleData[0])
            .environmentObject(CaseManager.shared)
    }
}
