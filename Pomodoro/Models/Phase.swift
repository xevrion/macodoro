import Foundation

/// The three kinds of session a Pomodoro cycle moves through.
enum Phase: Equatable {
    case work
    case shortBreak
    case longBreak

    /// Full duration of the phase in seconds.
    var duration: TimeInterval {
        switch self {
        case .work:
            return 25 * 60
        case .shortBreak:
            return 5 * 60
        case .longBreak:
            return 15 * 60
        }
    }

    /// Human readable label shown under the ring.
    var label: String {
        switch self {
        case .work:
            return "Focus"
        case .shortBreak:
            return "Break"
        case .longBreak:
            return "Long Break"
        }
    }

    /// True for either kind of break.
    var isBreak: Bool {
        self != .work
    }
}
