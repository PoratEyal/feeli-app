import SwiftUI

// MARK: - Button style: spring scale on press

private struct CardButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.93 : 1.0)
            .animation(.spring(response: 0.22, dampingFraction: 0.6), value: configuration.isPressed)
    }
}

// MARK: - Card

struct EmojiCardView: View {
    let emoji: String
    let label: String
    let color: CardColor
    let onTap: () -> Void
    let onAppear: () -> Void

    @State private var emojiScale: CGFloat = 1.0
    @State private var emojiRotation: Double = 0.0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        Button {
            UIImpactFeedbackGenerator(style: .light).impactOccurred(intensity: 0.6)
            playEmojiAnimation()
            onTap()
        } label: {
            VStack(spacing: 0) {
                // ── Emoji zone ────────────────────────────────
                Text(emoji)
                    .font(.system(size: 70))
                    .scaleEffect(emojiScale)
                    .rotationEffect(.degrees(emojiRotation))
                    .frame(maxWidth: .infinity, maxHeight: .infinity)

                // ── Label pill ────────────────────────────────
                Text(label)
                    .feeFont(.bold, size: 14, relativeTo: .body)
                    .foregroundStyle(.white)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .minimumScaleFactor(0.75)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 8)
                    .frame(maxWidth: .infinity)
                    .background(color.label, in: Capsule())
                    .padding(.horizontal, 14)
                    .padding(.bottom, 14)
            }
            .frame(minHeight: 155, maxHeight: 230)
            .contentShape(RoundedRectangle(cornerRadius: 24))
            .clipShape(RoundedRectangle(cornerRadius: 24))
            .glassEffect(
                Glass.regular.tint(color.background),
                in: RoundedRectangle(cornerRadius: 24)
            )
            .shadow(color: color.label.opacity(0.18), radius: 10, x: 0, y: 5)
        }
        .buttonStyle(CardButtonStyle())
        .accessibilityLabel(label)
        .accessibilityHint("לחץ להשמעה")
        .task { onAppear() }
    }

    // MARK: - Emoji pop + wiggle animation

    private func playEmojiAnimation() {
        guard !reduceMotion else { return }

        // 1. Gentle pop up + slight tilt
        withAnimation(.spring(response: 0.2, dampingFraction: 0.55)) {
            emojiScale = 1.12
            emojiRotation = -3
        }
        // 2. Settle back softly
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.18) {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                emojiScale = 1.0
                emojiRotation = 0
            }
        }
    }
}
