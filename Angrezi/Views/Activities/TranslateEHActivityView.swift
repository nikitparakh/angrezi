import SwiftUI

struct TranslateEHActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var userAnswer = ""
    @State private var selectedOptionId: String?
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var englishSentence: String {
        activity.content.sourceTextEn ?? activity.content.displayTextEn ?? ""
    }

    private var correctAnswer: String {
        activity.content.acceptableAnswersHi?.first ?? activity.content.correctAnswerString ?? ""
    }

    private var acceptableAnswers: [String] {
        activity.content.acceptableAnswersHi ?? [correctAnswer]
    }

    private var options: [MCQOption] {
        activity.content.options ?? []
    }

    private var useMCQ: Bool {
        !options.isEmpty
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi ?? "हिंदी में अनुवाद करें")

            // English sentence display
            VStack(spacing: Theme.Spacing.sm) {
                Text(englishSentence)
                    .font(Theme.Typography.title)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .multilineTextAlignment(.center)
            }
            .padding(Theme.Spacing.md)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(Theme.Colors.surface)
            )

            Spacer()

            if useMCQ {
                // MCQ-style options
                VStack(spacing: Theme.Spacing.sm) {
                    ForEach(options) { option in
                        OptionButton(
                            text: option.textHi ?? option.textEn,
                            isSelected: selectedOptionId == option.id,
                            state: mcqState(for: option)
                        ) {
                            guard !hasChecked else { return }
                            selectedOptionId = option.id
                        }
                    }
                }
            } else {
                // Text input
                TextField("हिंदी में लिखें...", text: $userAnswer)
                    .font(Theme.Typography.title2)
                    .multilineTextAlignment(.center)
                    .padding(Theme.Spacing.md)
                    .background(
                        RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                            .fill(Theme.Colors.surface)
                    )
                    .disabled(hasChecked)
            }

            Spacer()

            if hasChecked {
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctAnswer)
            }

            CheckButton(isDisabled: checkDisabled) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private var checkDisabled: Bool {
        if hasChecked { return true }
        if useMCQ { return selectedOptionId == nil }
        return userAnswer.trimmingCharacters(in: .whitespaces).isEmpty
    }

    private func mcqState(for option: MCQOption) -> OptionButtonState {
        guard hasChecked else { return .normal }
        if option.id == activity.content.correctOptionId { return .correct }
        if option.id == selectedOptionId { return .incorrect }
        return .normal
    }

    private func check() {
        if useMCQ {
            isCorrect = selectedOptionId == activity.content.correctOptionId
        } else {
            let trimmed = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
            isCorrect = acceptableAnswers.contains(where: { $0.lowercased() == trimmed })
        }
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "बिल्कुल सही!")
            : (activity.feedback?.incorrect?.displayHindi ?? "सही उत्तर: \(correctAnswer)")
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
