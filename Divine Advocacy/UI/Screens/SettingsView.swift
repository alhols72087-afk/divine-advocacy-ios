import SwiftUI

struct SettingsView: View {
    @Environment(NotificationManager.self) private var notificationManager

    @State private var reminderDate = Date()

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Toggle("Daily Reminder", isOn: Binding(
                        get: { notificationManager.remindersEnabled },
                        set: { notificationManager.remindersEnabled = $0 }
                    ))

                    if notificationManager.remindersEnabled {
                        DatePicker(
                            "Reminder Time",
                            selection: $reminderDate,
                            displayedComponents: .hourAndMinute
                        )
                        .onChange(of: reminderDate) { _, newValue in
                            let components = Calendar.current.dateComponents([.hour, .minute], from: newValue)
                            notificationManager.reminderHour = components.hour ?? 8
                            notificationManager.reminderMinute = components.minute ?? 0
                        }
                    }
                } header: {
                    Text("Notifications")
                } footer: {
                    Text("Receive a gentle daily prompt to pray and reflect.")
                }

                Section("About") {
                    VStack(alignment: .leading, spacing: DesignTokens.Spacing.sm) {
                        Text("Divine Advocacy")
                            .font(DesignTokens.Typography.serifTitle(20))

                        Text("A companion for intercessory prayer and Scripture on Christ our Advocate. All your prayers and journal entries stay on this device.")
                            .font(DesignTokens.Typography.body(15))
                            .foregroundStyle(DesignTokens.Colors.textSecondary)
                    }
                    .padding(.vertical, DesignTokens.Spacing.xs)

                    LabeledContent("Version", value: "1.0.0")
                }

                Section("Privacy") {
                    Label("Data stored locally only", systemImage: "lock.shield.fill")
                    Label("No account required", systemImage: "person.crop.circle.badge.checkmark")
                }
            }
            .navigationTitle("Settings")
            .task {
                await notificationManager.refreshAuthorizationStatus()
                syncReminderDate()
            }
        }
    }

    private func syncReminderDate() {
        var components = DateComponents()
        components.hour = notificationManager.reminderHour
        components.minute = notificationManager.reminderMinute
        reminderDate = Calendar.current.date(from: components) ?? Date()
    }
}

#Preview {
    SettingsView()
        .environment(NotificationManager())
}
