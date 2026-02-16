import SwiftUI

struct LessonCompleteView: View {
    let correctCount: Int
    let totalCount: Int
    let xpEarned: Int
    let lessonTitle: String

    @Environment(AppRouter.self) private var router

    @State private var showXP = false
    @State private var emojiScale: CGFloat = 0.1
    @State private var contentOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Celebration emoji
            Text("🎉")
                .font(.system(size: 80))
                .scaleEffect(emojiScale)

            // Congratulations text
            Text("बहुत अच्छा!")
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .padding(.top, Theme.Spacing.md)
                .opacity(contentOpacity)

            Text("Very Good!")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)
                .opacity(contentOpacity)

            // Lesson title
            if !lessonTitle.isEmpty {
                Text(lessonTitle)
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .padding(.top, Theme.Spacing.xs)
                    .opacity(contentOpacity)
            }

            // Score card
            VStack(spacing: Theme.Spacing.lg) {
                // Score
                HStack(spacing: Theme.Spacing.xl) {
                    ScoreStatView(
                        icon: "checkmark.circle.fill",
                        color: Theme.Colors.success,
                        value: "\(correctCount)/\(totalCount)",
                        label: "सही (Correct)"
                    )

                    // Divider
                    Rectangle()
                        .fill(Theme.Colors.textSecondary.opacity(0.2))
                        .frame(width: 1, height: 48)

                    // XP earned
                    ScoreStatView(
                        icon: "star.fill",
                        color: Theme.Colors.warning,
                        value: showXP ? "+\(xpEarned)" : "+0",
                        label: "XP अर्जित (Earned)"
                    )
                }
            }
            .padding(Theme.Spacing.lg)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(Theme.Colors.surface)
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
            )
            .padding(.top, Theme.Spacing.xl)
            .padding(.horizontal, Theme.Spacing.md)
            .opacity(contentOpacity)

            // Accuracy message
            if totalCount > 0 {
                let percentage = Int(Double(correctCount) / Double(totalCount) * 100)
                Text(accuracyMessage(percentage: percentage))
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, Theme.Spacing.md)
                    .opacity(contentOpacity)
            }

            Spacer()

            // Action buttons
            VStack(spacing: Theme.Spacing.md) {
                LargeButton(
                    "घर जाएं (Go Home)",
                    icon: "house.fill",
                    action: {
                        router.popToRoot()
                    }
                )

                LargeButton(
                    "अगला पाठ (Next Lesson)",
                    icon: "arrow.right",
                    style: .secondary,
                    action: {
                        // Pop back to lesson list so user can pick the next lesson
                        router.popToRoot()
                    }
                )
            }
            .padding(.bottom, Theme.Spacing.xl)
            .opacity(contentOpacity)
        }
        .padding(.horizontal, Theme.Layout.screenPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
        .navigationBarBackButtonHidden(true)
        .onAppear {
            // Staggered animations for celebration feel
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                emojiScale = 1.0
            }

            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                contentOpacity = 1.0
            }

            // Animate XP count after a delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                withAnimation(.easeOut(duration: 0.6)) {
                    showXP = true
                }
            }
        }
    }

    private func accuracyMessage(percentage: Int) -> String {
        switch percentage {
        case 90...100:
            return "शानदार! आप बहुत अच्छे हैं! (Excellent!)"
        case 70..<90:
            return "अच्छा काम! ऐसे ही जारी रखें (Good work!)"
        case 50..<70:
            return "अच्छी कोशिश! अभ्यास जारी रखें (Good try!)"
        default:
            return "कोई बात नहीं, फिर से कोशिश करें! (No worries, try again!)"
        }
    }
}

// MARK: - Score Stat View

private struct ScoreStatView: View {
    let icon: String
    let color: Color
    let value: String
    let label: String

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Image(systemName: icon)
                .font(.system(size: 28))
                .foregroundStyle(color)

            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .contentTransition(.numericText())

            Text(label)
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
    }
}
