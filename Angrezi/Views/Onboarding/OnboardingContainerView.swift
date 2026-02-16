import SwiftUI

struct OnboardingContainerView: View {
    let onComplete: () -> Void

    // MARK: - State

    @State private var currentStep: Int = 0
    @State private var selectedGoals: Set<LearningGoal> = []
    @State private var selectedLevel: EnglishLevel? = nil

    private let totalSteps = 4

    var body: some View {
        VStack(spacing: 0) {
            // MARK: - Top Bar

            HStack {
                // Progress dots
                HStack(spacing: Theme.Spacing.sm) {
                    ForEach(0..<totalSteps, id: \.self) { step in
                        Circle()
                            .fill(step <= currentStep ? Theme.Colors.primary : Theme.Colors.textSecondary.opacity(0.2))
                            .frame(width: 10, height: 10)
                            .scaleEffect(step == currentStep ? 1.2 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.7), value: currentStep)
                    }
                }

                Spacer()

                // Skip button (hidden on last step)
                if currentStep < totalSteps - 1 {
                    Button {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            currentStep = totalSteps - 1
                        }
                    } label: {
                        Text("छोड़ें (Skip)")
                            .font(.system(size: 15, weight: .medium, design: .rounded))
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }
                    .frame(minHeight: 48)
                }
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.top, Theme.Spacing.sm)

            // MARK: - Step Content

            TabView(selection: $currentStep) {
                WelcomeStepView()
                    .tag(0)
                    .padding(.horizontal, Theme.Layout.screenPadding)

                GoalSelectionView(selectedGoals: $selectedGoals)
                    .tag(1)
                    .padding(.horizontal, Theme.Layout.screenPadding)

                LevelCheckView(selectedLevel: $selectedLevel)
                    .tag(2)
                    .padding(.horizontal, Theme.Layout.screenPadding)

                OnboardingCompleteView(onComplete: onComplete)
                    .tag(3)
                    .padding(.horizontal, Theme.Layout.screenPadding)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut(duration: 0.3), value: currentStep)

            // MARK: - Bottom Button

            if currentStep < totalSteps - 1 {
                LargeButton(
                    "अगला (Next)",
                    icon: "arrow.right",
                    style: nextButtonStyle,
                    action: {
                        withAnimation(.easeInOut(duration: 0.3)) {
                            currentStep += 1
                        }
                    }
                )
                .disabled(!canAdvance)
                .opacity(canAdvance ? 1.0 : 0.5)
                .padding(.horizontal, Theme.Layout.screenPadding)
                .padding(.bottom, Theme.Spacing.xl)
            }
        }
        .background(Theme.Colors.background)
    }

    // MARK: - Helpers

    /// Whether the user can advance from the current step.
    private var canAdvance: Bool {
        switch currentStep {
        case 0:
            return true // Welcome: always can proceed
        case 1:
            return !selectedGoals.isEmpty // Goals: at least one selected
        case 2:
            return selectedLevel != nil // Level: must choose one
        default:
            return false
        }
    }

    /// Vary button style based on step readiness.
    private var nextButtonStyle: LargeButton.ButtonVariant {
        canAdvance ? .primary : .secondary
    }
}

#Preview {
    OnboardingContainerView(onComplete: {
        print("Onboarding complete!")
    })
}
