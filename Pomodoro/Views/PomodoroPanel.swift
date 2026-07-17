import SwiftUI

/// The popover panel shown when the menu bar item is clicked. Assembles the
/// ring, session dots, phase label, and control buttons over a Liquid Glass
/// background.
struct PomodoroPanel: View {
    @Bindable var timer: PomodoroTimer

    /// Tint follows the current phase so focus and breaks read differently.
    private var tint: Color {
        timer.phase.isBreak ? .green : .orange
    }

    var body: some View {
        VStack(spacing: 20) {
            header

            ProgressRing(
                progress: timer.progress,
                timeText: timer.formattedRemaining,
                tint: tint
            )

            Text(timer.phase.label)
                .font(.headline)
                .foregroundStyle(.secondary)

            SessionDots(
                completed: timer.completedSessions,
                total: PomodoroTimer.sessionsPerCycle,
                tint: tint
            )

            ControlButtons(
                isRunning: timer.isRunning,
                tint: tint,
                onToggle: timer.toggle,
                onReset: timer.reset,
                onSkip: timer.skip
            )
        }
        .padding(24)
        .frame(width: 280, height: 320)
        .glassEffect(in: .rect(cornerRadius: 20))
    }

    private var header: some View {
        HStack {
            Toggle(isOn: $timer.autoChain) {
                Text("Auto")
            }
            .toggleStyle(.switch)
            .controlSize(.mini)
            .help("Automatically start the next phase")

            Spacer()

            Menu {
                Toggle("Auto-chain phases", isOn: $timer.autoChain)
                Divider()
                Button("Quit macodoro") {
                    NSApplication.shared.terminate(nil)
                }
            } label: {
                Image(systemName: "gearshape")
                    .font(.system(size: 14, weight: .medium))
                    .foregroundStyle(.secondary)
            }
            .menuStyle(.borderlessButton)
            .frame(width: 24)
            .help("Settings")
        }
    }
}
