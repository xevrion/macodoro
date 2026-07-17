import SwiftUI

/// Circular ring that fills up as the current phase elapses, with the
/// remaining time shown in the center.
struct ProgressRing: View {
    /// Fraction of the phase completed, from 0 to 1.
    let progress: Double

    /// Time text shown in the middle, formatted MM:SS.
    let timeText: String

    /// Tint of the filled portion of the ring.
    let tint: Color

    var body: some View {
        ZStack {
            Circle()
                .stroke(tint.opacity(0.15), lineWidth: 12)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    tint,
                    style: StrokeStyle(lineWidth: 12, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.easeInOut(duration: 0.25), value: progress)

            Text(timeText)
                .font(.system(size: 44, weight: .semibold, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(.primary)
        }
        .frame(width: 180, height: 180)
    }
}
