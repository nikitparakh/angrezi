import SwiftUI

struct SentenceOrderActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var placedWords: [String] = []
    @State private var availableWords: [String] = []
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var correctOrder: [String] {
        activity.content.correctOrder ?? activity.content.jumbledWords ?? []
    }

    private var hindiTranslation: String {
        activity.content.correctSentenceHi ?? ""
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            if !hindiTranslation.isEmpty {
                Text(hindiTranslation)
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.primary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, Theme.Spacing.md)
            }

            // Sentence area
            SentenceArea(words: placedWords, hasChecked: hasChecked, isCorrect: isCorrect) { word in
                guard !hasChecked else { return }
                removeWord(word)
            }

            Spacer()

            // Available word chips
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
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctOrder.joined(separator: " "))
            }

            CheckButton(isDisabled: placedWords.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
        .onAppear {
            availableWords = (activity.content.jumbledWords ?? correctOrder).shuffled()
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
        isCorrect = placedWords == correctOrder
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "बिल्कुल सही!")
            : (activity.feedback?.incorrect?.displayHindi ?? "सही क्रम: \(correctOrder.joined(separator: " "))")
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

// MARK: - Sentence Area

private struct SentenceArea: View {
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
                    PlacedChip(text: word, hasChecked: hasChecked, isCorrect: isCorrect) {
                        onTap(word)
                    }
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
}

private struct PlacedChip: View {
    let text: String
    let hasChecked: Bool
    let isCorrect: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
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

    private var chipColor: Color {
        guard hasChecked else { return Theme.Colors.primary }
        return isCorrect ? Theme.Colors.success : Theme.Colors.warning
    }
}
