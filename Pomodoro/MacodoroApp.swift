import SwiftUI
import UserNotifications

/// Lets notifications appear as banners even when macodoro is the front app.
final class NotificationDelegate: NSObject, UNUserNotificationCenterDelegate {
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification,
        withCompletionHandler completionHandler:
            @escaping (UNNotificationPresentationOptions) -> Void
    ) {
        completionHandler([.banner, .sound])
    }
}

@main
struct MacodoroApp: App {
    @State private var timer = PomodoroTimer()
    private let notificationDelegate = NotificationDelegate()

    init() {
        UNUserNotificationCenter.current().delegate = notificationDelegate
        NotificationManager.shared.requestAuthorization()
        timer.onPhaseFinished = { phase in
            NotificationManager.shared.notifyPhaseFinished(phase)
        }
    }

    var body: some Scene {
        MenuBarExtra {
            PomodoroPanel(timer: timer)
        } label: {
            menuBarLabel
        }
        .menuBarExtraStyle(.window)
    }

    /// Icon only when idle, icon plus MM:SS countdown while running.
    @ViewBuilder
    private var menuBarLabel: some View {
        if timer.isRunning {
            HStack(spacing: 4) {
                Image(systemName: "timer")
                Text(timer.formattedRemaining)
                    .monospacedDigit()
            }
        } else {
            Image(systemName: "timer")
        }
    }
}
