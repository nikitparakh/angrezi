import SwiftUI

struct FeedbackOverlay: View {
    let isCorrect: Bool
    let onDismiss: () -> Void

    @State private var isVisible = false

    var body: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 56))
                .foregroundStyle(isCorrect ? Theme.Colors.success : Theme.Colors.warning)

            Text(isCorrect ? "सही! बहुत अच्छा!" : "कोई बात नहीं, फिर से कोशिश करें")
                .font(Theme.Typography.title2)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)
        }
        .padding(Theme.Spacing.lg)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.15), radius: 20, x: 0, y: -4)
        )
        .padding(.horizontal, Theme.Spacing.screenPadding)
        .offset(y: isVisible ? 0 : 300)
        .opacity(isVisible ? 1 : 0)
        .onAppear {
            triggerHaptic()
            withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
                isVisible = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                withAnimation(.easeIn(duration: 0.25)) {
                    isVisible = false
                }
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    onDismiss()
                }
            }
        }
    }

    // MARK: - Haptic

    private func triggerHaptic() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(isCorrect ? .success : .warning)
    }
}

// MARK: - Preview

#Preview("Correct") {
    ZStack {
        Color.black.opacity(0.3).ignoresSafeArea()
        VStack {
            Spacer()
            FeedbackOverlay(isCorrect: true, onDismiss: {})
        }
    }
}

#Preview("Incorrect") {
    ZStack {
        Color.black.opacity(0.3).ignoresSafeArea()
        VStack {
            Spacer()
            FeedbackOverlay(isCorrect: false, onDismiss: {})
        }
    }
}
