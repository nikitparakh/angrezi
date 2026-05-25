import SwiftUI

struct MCQActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var selectedOptionId: String?
    @State private var hasChecked = false

    private var options: [MCQOption] {
        activity.content.options ?? []
    }

    private var correctOptionId: String? {
        activity.content.correctOptionId
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            if let question = activity.content.questionEn ?? activity.content.questionHi {
                Text(question)
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Theme.Spacing.md)
            }

            Spacer()

            VStack(spacing: Theme.Spacing.sm) {
                ForEach(options) { option in
                    OptionButton(
                        text: option.textEn,
                        isSelected: selectedOptionId == option.id,
                        state: optionState(for: option)
                    ) {
                        guard !hasChecked else { return }
                        selectedOptionId = option.id
                    }
                }
            }

            Spacer()

            CheckButton(isDisabled: selectedOptionId == nil || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func optionState(for option: MCQOption) -> OptionButtonState {
        guard hasChecked else { return .normal }
        if option.id == correctOptionId { return .correct }
        if option.id == selectedOptionId { return .incorrect }
        return .normal
    }

    private func check() {
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let isCorrect = correctOptionId == selectedOptionId
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "बहुत अच्छा!")
            : (activity.feedback?.incorrect?.displayHindi ?? "फिर से कोशिश करें")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            onComplete(ActivityScore(
                isCorrect: isCorrect,
                pointsEarned: isCorrect ? activity.points : 0,
                maxPoints: activity.points,
                feedback: feedback
            ))
        }
    }
}

// MARK: - Shared Helpers

struct InstructionHeader: View {
    let text: String?
    var body: some View {
        if let text, !text.isEmpty {
            Text(text)
                .font(Theme.Typography.headline)
                .foregroundStyle(Theme.Colors.primary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.sm)
        }
    }
}

enum OptionButtonState { case normal, correct, incorrect }

struct OptionButton: View {
    let text: String
    let isSelected: Bool
    let state: OptionButtonState
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(Theme.Typography.body)
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity, minHeight: 48)
                .padding(.horizontal, Theme.Spacing.md)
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
        case .normal: return Theme.Colors.textPrimary
        }
    }
}

struct CheckButton: View {
    var label: String = "जाँचें (Check)"
    var isDisabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(Theme.Typography.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: Theme.Layout.buttonHeight)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(isDisabled ? Theme.Colors.primary.opacity(0.4) : Theme.Colors.primary)
                )
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
    }
}
