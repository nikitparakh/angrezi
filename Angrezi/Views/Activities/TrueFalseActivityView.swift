import SwiftUI

struct TrueFalseActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var selectedAnswer: Bool?
    @State private var hasChecked = false

    private var statement: String {
        activity.content.statementEn ?? ""
    }

    private var statementHi: String? {
        activity.content.statementHi
    }

    private var isTrue: Bool {
        activity.content.correctAnswerBool ?? true
    }

    private var explanation: String {
        activity.content.explanationHi ?? activity.content.explanationEn ?? ""
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            Spacer()

            // Statement card
            VStack(spacing: Theme.Spacing.sm) {
                Text(statement)
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.center)

                if let hindiTranslation = statementHi, !hindiTranslation.isEmpty {
                    Text(hindiTranslation)
                        .font(Theme.Typography.body)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
            }
            .padding(Theme.Spacing.lg)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(Theme.Colors.surface)
                    .shadow(color: .black.opacity(0.06), radius: 8, y: 2)
            )

            Spacer()

            // True / False buttons
            HStack(spacing: Theme.Spacing.md) {
                TFButton(
                    label: "सही (True)",
                    icon: "checkmark.circle.fill",
                    isSelected: selectedAnswer == true,
                    state: tfState(for: true)
                ) {
                    guard !hasChecked else { return }
                    selectedAnswer = true
                }

                TFButton(
                    label: "गलत (False)",
                    icon: "xmark.circle.fill",
                    isSelected: selectedAnswer == false,
                    state: tfState(for: false)
                ) {
                    guard !hasChecked else { return }
                    selectedAnswer = false
                }
            }

            // Explanation
            if hasChecked, !explanation.isEmpty {
                Text(explanation)
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(Theme.Spacing.md)
                    .frame(maxWidth: .infinity)
                    .background(
                        RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                            .fill(Theme.Colors.surface)
                    )
            }

            Spacer()

            CheckButton(isDisabled: selectedAnswer == nil || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func tfState(for value: Bool) -> OptionButtonState {
        guard hasChecked else { return .normal }
        if value == isTrue { return .correct }
        if value == selectedAnswer { return .incorrect }
        return .normal
    }

    private func check() {
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let correct = selectedAnswer == isTrue
        let feedback = correct
            ? (activity.feedback?.correct?.displayHindi ?? "सही जवाब!")
            : (activity.feedback?.incorrect?.displayHindi ?? "गलत! \(explanation)")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            onComplete(ActivityScore(
                isCorrect: correct,
                pointsEarned: correct ? activity.points : 0,
                maxPoints: activity.points,
                feedback: feedback
            ))
        }
    }
}

// MARK: - TF Button

private struct TFButton: View {
    let label: String
    let icon: String
    let isSelected: Bool
    let state: OptionButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: Theme.Spacing.sm) {
                Image(systemName: icon)
                    .font(.system(size: 32, weight: .medium))
                Text(label)
                    .font(Theme.Typography.headline)
            }
            .foregroundStyle(foreground)
            .frame(maxWidth: .infinity)
            .frame(minHeight: 100)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(background)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .stroke(border, lineWidth: isSelected || state != .normal ? 2 : 0)
            )
        }
        .buttonStyle(.plain)
    }

    private var background: Color {
        switch state {
        case .correct: return Theme.Colors.success.opacity(0.15)
        case .incorrect: return Theme.Colors.warning.opacity(0.15)
        case .normal: return isSelected ? Theme.Colors.primary.opacity(0.1) : Theme.Colors.surface
        }
    }

    private var border: Color {
        switch state {
        case .correct: return Theme.Colors.success
        case .incorrect: return Theme.Colors.warning
        case .normal: return isSelected ? Theme.Colors.primary : .clear
        }
    }

    private var foreground: Color {
        switch state {
        case .correct: return Theme.Colors.success
        case .incorrect: return Theme.Colors.warning
        case .normal: return isSelected ? Theme.Colors.primary : Theme.Colors.textPrimary
        }
    }
}
