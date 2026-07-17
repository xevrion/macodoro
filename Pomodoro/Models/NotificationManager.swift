import Foundation
import UserNotifications

/// Requests permission and posts local notifications when a phase ends.
final class NotificationManager {
    static let shared = NotificationManager()

    private init() {}

    /// Asks for notification permission. Safe to call on every launch.
    func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(
            options: [.alert, .sound]
        ) { _, error in
            if let error {
                print("Notification authorization failed: \(error)")
            }
        }
    }

    /// Posts a notification describing which phase just ended.
    func notifyPhaseFinished(_ phase: Phase) {
        let content = UNMutableNotificationContent()
        content.sound = .default

        if phase.isBreak {
            content.title = "Break over"
            content.body = "Back to work."
        } else {
            content.title = "Focus session done"
            content.body = "Time for a break."
        }

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil
        )
        UNUserNotificationCenter.current().add(request)
    }
}
