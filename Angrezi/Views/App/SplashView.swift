import SwiftUI

struct SplashView: View {
    @Environment(ProgressService.self) private var progressService

    @State private var isActive = false
    @State private var showOnboarding = false
    @State private var opacity = 0.0
    @State private var scale = 0.8

    var body: some View {
        if isActive {
            if showOnboarding {
                OnboardingContainerView(onComplete: {
                    let profile = progressService.getOrCreateProfile()
                    profile.onboardingCompleted = true
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showOnboarding = false
                    }
                })
            } else {
                RootView()
            }
        } else {
            VStack(spacing: Theme.Spacing.lg) {
                Spacer()

                VStack(spacing: Theme.Spacing.md) {
                    Text("अंग्रेज़ी")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.primary)

                    Text("Angrezi")
                        .font(.system(size: 24, weight: .medium, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)

                    Text("English सीखें, अपनी भाषा में")
                        .font(.system(size: 17, weight: .regular, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .padding(.top, Theme.Spacing.sm)
                }
                .scaleEffect(scale)
                .opacity(opacity)

                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Theme.Colors.background)
            .onAppear {
                withAnimation(.spring(duration: 0.6)) {
                    opacity = 1.0
                    scale = 1.0
                }

                let profile = progressService.getOrCreateProfile()
                let needsOnboarding = !profile.onboardingCompleted

                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    withAnimation(.easeInOut(duration: 0.3)) {
                        showOnboarding = needsOnboarding
                        isActive = true
                    }
                }
            }
        }
    }
}

#Preview {
    SplashView()
}
