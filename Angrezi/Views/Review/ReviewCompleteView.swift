import SwiftUI

struct ReviewCompleteView: View {
    let reviewedCount: Int

    @Environment(AppRouter.self) private var router

    @State private var emojiScale: CGFloat = 0.1
    @State private var contentOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Celebration emoji
            Text("🌟")
                .font(.system(size: 72))
                .scaleEffect(emojiScale)

            // Congratulations
            Text("दोहराई पूरी!")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .padding(.top, Theme.Spacing.md)
                .opacity(contentOpacity)

            Text("Review Complete!")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)
                .opacity(contentOpacity)

            // Stats card
            VStack(spacing: Theme.Spacing.md) {
                HStack(spacing: Theme.Spacing.sm) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(Theme.Colors.success)

                    Text("\(reviewedCount) शब्द दोहराए")
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)
                }

                HStack(spacing: Theme.Spacing.sm) {
                    Image(systemName: "brain.head.profile")
                        .font(.system(size: 24))
                        .foregroundStyle(Theme.Colors.primary)

                    Text("\(reviewedCount) words reviewed")
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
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
            .opacity(contentOpacity)

            // Encouragement
            Text("बहुत अच्छा! अभ्यास से सीखना बेहतर होता है")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.md)
                .opacity(contentOpacity)

            Text("Practice makes perfect!")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
                .opacity(contentOpacity)

            Spacer()

            // Go home button
            LargeButton(
                "घर जाएं (Go Home)",
                icon: "house.fill",
                action: {
                    router.popToRoot()
                }
            )
            .padding(.bottom, Theme.Spacing.xl)
            .opacity(contentOpacity)
        }
        .padding(.horizontal, Theme.Layout.screenPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                emojiScale = 1.0
            }

            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                contentOpacity = 1.0
            }
        }
    }
}
