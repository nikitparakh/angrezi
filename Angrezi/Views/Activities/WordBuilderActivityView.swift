import SwiftUI

struct WordBuilderActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var placedLetters: [String] = []
    @State private var availableLetters: [String] = []
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var correctWord: String {
        activity.content.correctWord ?? activity.content.correctSpelling ?? activity.content.correctAnswerString ?? ""
    }

    private var scrambled: [String] {
        activity.content.scrambledLetters ?? correctWord.map(String.init).shuffled()
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            if let hindi = activity.content.displayTextHi, !hindi.isEmpty {
                Text(hindi)
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.primary)
            }

            // Built word display
            BuiltWordArea(letters: placedLetters, hasChecked: hasChecked, isCorrect: isCorrect) { letter in
                guard !hasChecked else { return }
                removeLetter(letter)
            }

            Spacer()

            // Scrambled letters
            FlowLayout(spacing: Theme.Spacing.sm) {
                ForEach(Array(availableLetters.enumerated()), id: \.offset) { _, letter in
                    LetterChip(letter: letter, isDisabled: hasChecked) {
                        guard !hasChecked else { return }
                        placeLetter(letter)
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.sm)

            Spacer()

            if hasChecked {
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctWord)
            }

            CheckButton(isDisabled: placedLetters.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
        .onAppear {
            availableLetters = scrambled
        }
    }

    private func placeLetter(_ letter: String) {
        if let idx = availableLetters.firstIndex(of: letter) {
            availableLetters.remove(at: idx)
            placedLetters.append(letter)
        }
    }

    private func removeLetter(_ letter: String) {
        if let idx = placedLetters.firstIndex(of: letter) {
            placedLetters.remove(at: idx)
            availableLetters.append(letter)
        }
    }

    private func check() {
        let built = placedLetters.joined()
        isCorrect = built.lowercased() == correctWord.lowercased()
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "सही शब्द!")
            : (activity.feedback?.incorrect?.displayHindi ?? "सही शब्द: \(correctWord)")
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

// MARK: - Built Word Area

private struct BuiltWordArea: View {
    let letters: [String]
    let hasChecked: Bool
    let isCorrect: Bool
    let onTap: (String) -> Void

    var body: some View {
        HStack(spacing: Theme.Spacing.xs) {
            if letters.isEmpty {
                Text("अक्षर यहाँ रखें")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
            } else {
                ForEach(Array(letters.enumerated()), id: \.offset) { _, letter in
                    Button { onTap(letter) } label: {
                        Text(letter)
                            .font(Theme.Typography.title)
                            .foregroundStyle(.white)
                            .frame(width: 48, height: 48)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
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

// MARK: - Letter Chip

private struct LetterChip: View {
    let letter: String
    let isDisabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(letter)
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)
                .frame(width: 48, height: 48)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 2, y: 1)
                )
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.4 : 1)
    }
}
