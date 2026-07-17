import SwiftUI

/// Row of dots showing progress through the four work sessions of a cycle.
/// Completed sessions are filled, pending ones are outlined.
struct SessionDots: View {
    /// How many work sessions are done in the current cycle.
    let completed: Int

    /// Total work sessions in one cycle.
    let total: Int

    /// Tint of the filled dots.
    let tint: Color

    var body: some View {
        HStack(spacing: 10) {
            ForEach(0..<total, id: \.self) { index in
                Circle()
                    .fill(index < completed ? tint : Color.clear)
                    .overlay(
                        Circle().stroke(tint.opacity(0.5), lineWidth: 1.5)
                    )
                    .frame(width: 10, height: 10)
            }
        }
        .animation(.easeInOut(duration: 0.2), value: completed)
    }
}
