import SwiftUI

struct ListenChooseActivityView: View {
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

            Spacer()

            // Large audio button
            VStack(spacing: Theme.Spacing.sm) {
                AudioPlayButton(
                    audioFile: activity.content.audioUrl ?? activity.content.audio,
                    englishText: activity.content.audioText ?? activity.content.displayTextEn,
                    size: 80
                )

                Text("सुनने के लिए टैप करें")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            Spacer()

            // Options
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
            : (activity.feedback?.incorrect?.displayHindi ?? "फिर से सुनें")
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
