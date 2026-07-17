import Foundation
import Observation

/// Drives the Pomodoro state machine and owns all timer state.
///
/// The cycle moves through phases like this:
///
///     work -> shortBreak -> work -> shortBreak -> work -> shortBreak
///          -> work -> longBreak -> (cycle resets)
///
/// A cycle is four work sessions. After the fourth work session the timer
/// runs a long break instead of a short one, then the completed session
/// count resets and the cycle starts over.
///
/// When `autoChain` is on, the next phase starts automatically as soon as
/// the current one ends. When it is off, the timer stops at each phase
/// boundary and waits for the user to press Start.
@Observable
final class PomodoroTimer {
    /// Number of work sessions in one full cycle.
    static let sessionsPerCycle = 4

    /// The phase currently loaded into the timer.
    private(set) var phase: Phase = .work

    /// Seconds left in the current phase.
    private(set) var remaining: TimeInterval = Phase.work.duration

    /// Whether the countdown is actively ticking.
    private(set) var isRunning = false

    /// Work sessions finished so far in the current cycle (0 to 4).
    private(set) var completedSessions = 0

    /// When true, phases start the next one automatically at a boundary.
    var autoChain = true

    /// Fired when a phase finishes, so the app can post a notification.
    /// The argument is the phase that just ended.
    var onPhaseFinished: ((Phase) -> Void)?

    private var ticker: Timer?

    // MARK: Derived values

    /// Fraction of the current phase already elapsed, from 0 to 1.
    var progress: Double {
        let total = phase.duration
        guard total > 0 else { return 0 }
        return (total - remaining) / total
    }

    /// Remaining time formatted as MM:SS.
    var formattedRemaining: String {
        let clamped = max(0, remaining)
        let minutes = Int(clamped) / 60
        let seconds = Int(clamped) % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    // MARK: Controls

    /// Starts or resumes the countdown.
    func start() {
        guard !isRunning else { return }
        isRunning = true
        let timer = Timer(timeInterval: 1, repeats: true) { [weak self] _ in
            self?.tick()
        }
        RunLoop.main.add(timer, forMode: .common)
        ticker = timer
    }

    /// Pauses the countdown without changing the remaining time.
    func pause() {
        isRunning = false
        ticker?.invalidate()
        ticker = nil
    }

    /// Toggles between running and paused.
    func toggle() {
        isRunning ? pause() : start()
    }

    /// Resets the current phase back to its full duration.
    /// Does not advance the cycle or change the phase.
    func reset() {
        pause()
        remaining = phase.duration
    }

    /// Ends the current phase immediately and moves to the next one.
    func skip() {
        pause()
        advance()
    }

    // MARK: Internals

    private func tick() {
        remaining -= 1
        if remaining <= 0 {
            let finished = phase
            pause()
            onPhaseFinished?(finished)
            advance()
        }
    }

    /// Moves to the next phase in the cycle and, if auto-chaining, starts it.
    private func advance() {
        if phase == .work {
            completedSessions += 1
            if completedSessions >= Self.sessionsPerCycle {
                phase = .longBreak
            } else {
                phase = .shortBreak
            }
        } else {
            if phase == .longBreak {
                completedSessions = 0
            }
            phase = .work
        }

        remaining = phase.duration

        if autoChain {
            start()
        }
    }
}
