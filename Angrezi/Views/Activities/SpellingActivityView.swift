import SwiftUI

struct SpellingActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var userInput = ""
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var correctSpelling: String {
        activity.content.correctSpelling ?? activity.content.correctAnswerString ?? activity.content.displayTextEn ?? ""
    }

    private var displayWord: String {
        activity.content.displayTextHi ?? activity.content.displayTextEn ?? ""
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            Spacer()

            // Word display and audio
            VStack(spacing: Theme.Spacing.md) {
                AudioPlayButton(audioFile: activity.content.audioUrl ?? activity.content.audio, englishText: correctSpelling, size: 64)

                if !displayWord.isEmpty {
                    Text(displayWord)
                        .font(Theme.Typography.title)
                        .foregroundStyle(Theme.Colors.primary)
                }

                if let phonetic = activity.content.transliteration ?? activity.content.phoneticHint, !phonetic.isEmpty {
                    Text(phonetic)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }

            Spacer()

            // Text input
            TextField("Type the spelling...", text: $userInput)
                .font(Theme.Typography.title2)
                .multilineTextAlignment(.center)
                .padding(Theme.Spacing.md)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .stroke(borderColor, lineWidth: hasChecked ? 2 : 0)
                )
                .disabled(hasChecked)

            if hasChecked {
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctSpelling)
            }

            Spacer()

            CheckButton(isDisabled: userInput.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private var borderColor: Color {
        guard hasChecked else { return .clear }
        return isCorrect ? Theme.Colors.success : Theme.Colors.warning
    }

    private func check() {
        isCorrect = userInput.trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased() == correctSpelling.lowercased()
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "सही स्पेलिंग!")
            : (activity.feedback?.incorrect?.displayHindi ?? "सही स्पेलिंग: \(correctSpelling)")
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
