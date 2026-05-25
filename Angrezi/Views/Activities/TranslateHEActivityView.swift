import SwiftUI

struct TranslateHEActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var placedWords: [String] = []
    @State private var availableWords: [String] = []
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var hindiSentence: String {
        activity.content.sourceTextHi ?? activity.content.displayTextHi ?? ""
    }

    private var correctAnswer: String {
        activity.content.acceptableAnswersEn?.first ?? activity.content.correctAnswerString ?? ""
    }

    private var acceptableAnswers: [String] {
        activity.content.acceptableAnswersEn ?? [correctAnswer]
    }

    private var wordBank: [String] {
        activity.content.acceptableAnswers ?? correctAnswer.components(separatedBy: " ")
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi ?? "अंग्रेज़ी में अनुवाद करें")

            // Hindi sentence display
            Text(hindiSentence)
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.primary)
                .multilineTextAlignment(.center)
                .padding(Theme.Spacing.md)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.primary.opacity(0.08))
                )

            // Placed words area
            PlacedWordsArea(words: placedWords, hasChecked: hasChecked, isCorrect: isCorrect) { word in
                guard !hasChecked else { return }
                removeWord(word)
            }

            Spacer()

            // Word bank
            FlowLayout(spacing: Theme.Spacing.sm) {
                ForEach(Array(availableWords.enumerated()), id: \.offset) { _, word in
                    WordChip(text: word, isDisabled: hasChecked) {
                        guard !hasChecked else { return }
                        placeWord(word)
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.sm)

            Spacer()

            if hasChecked {
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctAnswer)
            }

            CheckButton(isDisabled: placedWords.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
        .onAppear {
            availableWords = wordBank.shuffled()
        }
    }

    private func placeWord(_ word: String) {
        if let idx = availableWords.firstIndex(of: word) {
            availableWords.remove(at: idx)
            placedWords.append(word)
        }
    }

    private func removeWord(_ word: String) {
        if let idx = placedWords.firstIndex(of: word) {
            placedWords.remove(at: idx)
            availableWords.append(word)
        }
    }

    private func check() {
        let built = placedWords.joined(separator: " ").lowercased()
        isCorrect = acceptableAnswers.contains(where: { $0.lowercased() == built })
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "सही अनुवाद!")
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

// MARK: - Placed Words Area

private struct PlacedWordsArea: View {
    let words: [String]
    let hasChecked: Bool
    let isCorrect: Bool
    let onTap: (String) -> Void

    var body: some View {
        FlowLayout(spacing: Theme.Spacing.sm) {
            if words.isEmpty {
                Text("शब्दों को यहाँ रखें")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .frame(minHeight: 48)
            } else {
                ForEach(Array(words.enumerated()), id: \.offset) { _, word in
                    Button { onTap(word) } label: {
                        Text(word)
                            .font(Theme.Typography.body)
                            .foregroundStyle(.white)
                            .padding(.horizontal, Theme.Spacing.md)
                            .frame(minHeight: 48)
                            .background(
                                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                                    .fill(chipColor)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(Theme.Spacing.md)
        .frame(maxWidth: .infinity, minHeight: 80)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        )
    }

    private var chipColor: Color {
        guard hasChecked else { return Theme.Colors.primary }
        return isCorrect ? Theme.Colors.success : Theme.Colors.warning
    }
}
