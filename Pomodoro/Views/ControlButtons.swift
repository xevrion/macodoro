import SwiftUI

/// The three action buttons under the ring: Reset, Start/Pause, and Skip.
struct ControlButtons: View {
    let isRunning: Bool
    let tint: Color

    let onToggle: () -> Void
    let onReset: () -> Void
    let onSkip: () -> Void

    var body: some View {
        HStack(spacing: 16) {
            circleButton(system: "arrow.counterclockwise", action: onReset)
                .help("Reset current phase")

            Button(action: onToggle) {
                Image(systemName: isRunning ? "pause.fill" : "play.fill")
                    .font(.system(size: 22, weight: .bold))
                    .frame(width: 60, height: 60)
                    .foregroundStyle(.white)
                    .background(tint, in: Circle())
            }
            .buttonStyle(.plain)
            .help(isRunning ? "Pause" : "Start")

            circleButton(system: "forward.fill", action: onSkip)
                .help("Skip to next phase")
        }
    }

    private func circleButton(system: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: system)
                .font(.system(size: 16, weight: .semibold))
                .frame(width: 44, height: 44)
                .foregroundStyle(.primary)
                .background(.thinMaterial, in: Circle())
        }
        .buttonStyle(.plain)
    }
}
