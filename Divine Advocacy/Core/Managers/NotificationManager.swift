import Foundation
import UserNotifications

@Observable
@MainActor
final class NotificationManager {
    var isAuthorized = false
    var remindersEnabled: Bool {
        get { UserDefaults.standard.bool(forKey: Self.remindersKey) }
        set {
            UserDefaults.standard.set(newValue, forKey: Self.remindersKey)
            if newValue {
                Task { await scheduleDailyReminder() }
            } else {
                cancelDailyReminder()
            }
        }
    }

    var reminderHour: Int {
        get {
            let stored = UserDefaults.standard.integer(forKey: Self.reminderHourKey)
            return stored == 0 ? 8 : stored
        }
        set {
            UserDefaults.standard.set(newValue, forKey: Self.reminderHourKey)
            if remindersEnabled {
                Task { await scheduleDailyReminder() }
            }
        }
    }

    var reminderMinute: Int {
        get { UserDefaults.standard.integer(forKey: Self.reminderMinuteKey) }
        set {
            UserDefaults.standard.set(newValue, forKey: Self.reminderMinuteKey)
            if remindersEnabled {
                Task { await scheduleDailyReminder() }
            }
        }
    }

    private static let remindersKey = "dailyRemindersEnabled"
    private static let reminderHourKey = "reminderHour"
    private static let reminderMinuteKey = "reminderMinute"
    private static let notificationID = "daily-advocacy-reminder"

    func requestAuthorization() async {
        let center = UNUserNotificationCenter.current()
        do {
            let granted = try await center.requestAuthorization(options: [.alert, .sound, .badge])
            isAuthorized = granted
        } catch {
            isAuthorized = false
        }
    }

    func refreshAuthorizationStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        isAuthorized = settings.authorizationStatus == .authorized
    }

    func scheduleDailyReminder() async {
        if !isAuthorized {
            await requestAuthorization()
        }
        guard isAuthorized else { return }

        let center = UNUserNotificationCenter.current()
        center.removePendingNotificationRequests(withIdentifiers: [Self.notificationID])

        var components = DateComponents()
        components.hour = reminderHour
        components.minute = reminderMinute

        let content = UNMutableNotificationContent()
        content.title = "Time to Pray"
        content.body = "Take a moment for intercession and reflection with Divine Advocacy."
        content.sound = .default

        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request = UNNotificationRequest(
            identifier: Self.notificationID,
            content: content,
            trigger: trigger
        )

        try? await center.add(request)
    }

    func cancelDailyReminder() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [Self.notificationID])
    }
}
