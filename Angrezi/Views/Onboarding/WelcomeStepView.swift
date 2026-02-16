import SwiftUI

struct WelcomeStepView: View {
    @State private var iconScale: CGFloat = 0.5
    @State private var contentOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Book icon illustration
            Image(systemName: "book.circle.fill")
                .font(.system(size: 100))
                .foregroundStyle(Theme.Colors.primary)
                .scaleEffect(iconScale)
                .padding(.bottom, Theme.Spacing.xl)

            // App name in Hindi
            Text("अंग्रेज़ी")
                .font(.system(size: 52, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.primary)
                .opacity(contentOpacity)

            // App name in English
            Text("Angrezi")
                .font(.system(size: 22, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.xs)
                .opacity(contentOpacity)

            // Greeting
            Text("नमस्ते!")
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .padding(.top, Theme.Spacing.xxl)
                .opacity(contentOpacity)

            // Subtitle
            Text("अंग्रेज़ी में आपका स्वागत है!")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.sm)
                .opacity(contentOpacity)

            // English translation
            Text("Welcome to learning English!")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.xs)
                .opacity(contentOpacity)

            // Tagline
            Text("अपनी भाषा में, अपनी रफ़्तार से")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.lg)
                .opacity(contentOpacity)

            Text("In your language, at your pace")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary.opacity(0.7))
                .padding(.top, Theme.Spacing.xs)
                .opacity(contentOpacity)

            Spacer()
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                iconScale = 1.0
            }
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                contentOpacity = 1.0
            }
        }
    }
}

#Preview {
    WelcomeStepView()
        .padding(.horizontal, Theme.Layout.screenPadding)
        .background(Theme.Colors.background)
}
