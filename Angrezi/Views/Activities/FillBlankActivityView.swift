import SwiftUI

struct FillBlankActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var userAnswer = ""
    @State private var hasChecked = false
    @State private var isCorrect = false

    private var sentence: String {
        activity.content.sentenceTemplateEn ?? "___"
    }

    private var correctAnswer: String {
        activity.content.correctAnswerString ?? ""
    }

    private var wordBank: [String] {
        activity.content.acceptableAnswers ?? []
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            SentenceDisplay(sentence: sentence)

            if hasChecked {
                FeedbackBanner(isCorrect: isCorrect, correctAnswer: correctAnswer)
            }

            Spacer()

            if wordBank.isEmpty {
                TextField("Type your answer...", text: $userAnswer)
                    .font(Theme.Typography.title2)
                    .multilineTextAlignment(.center)
                    .padding(Theme.Spacing.md)
                    .background(
                        RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                            .fill(Theme.Colors.surface)
                    )
                    .disabled(hasChecked)
            } else {
                WordBankView(words: wordBank, selectedWord: userAnswer, hasChecked: hasChecked) { word in
                    userAnswer = word
                }
            }

            Spacer()

            CheckButton(isDisabled: userAnswer.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func check() {
        isCorrect = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines)
            .lowercased() == correctAnswer.lowercased()
        withAnimation(.easeInOut(duration: 0.3)) { hasChecked = true }
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "सही जवाब!")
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

// MARK: - Sentence Display

private struct SentenceDisplay: View {
    let sentence: String

    var body: some View {
        let parts = sentence.components(separatedBy: "___")
        HStack(spacing: 4) {
            ForEach(Array(parts.enumerated()), id: \.offset) { index, part in
                Text(part)
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.textPrimary)
                if index < parts.count - 1 {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Theme.Colors.primary.opacity(0.2))
                        .frame(width: 60, height: 4)
                        .padding(.bottom, 2)
                }
            }
        }
        .padding(Theme.Spacing.md)
    }
}

// MARK: - Feedback Banner

struct FeedbackBanner: View {
    let isCorrect: Bool
    let correctAnswer: String

    var body: some View {
        HStack {
            Image(systemName: isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
            Text(isCorrect ? "सही!" : "उत्तर: \(correctAnswer)")
                .font(Theme.Typography.headline)
        }
        .foregroundStyle(isCorrect ? Theme.Colors.success : Theme.Colors.warning)
        .padding(Theme.Spacing.sm)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill((isCorrect ? Theme.Colors.success : Theme.Colors.warning).opacity(0.12))
        )
    }
}

// MARK: - Word Bank

struct WordBankView: View {
    let words: [String]
    let selectedWord: String
    let hasChecked: Bool
    let onSelect: (String) -> Void

    var body: some View {
        FlowLayout(spacing: Theme.Spacing.sm) {
            ForEach(words, id: \.self) { word in
                WordChip(text: word, isSelected: word == selectedWord) {
                    guard !hasChecked else { return }
                    onSelect(word)
                }
            }
        }
    }
}

struct WordChip: View {
    let text: String
    var isSelected: Bool = false
    var isDisabled: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(Theme.Typography.body)
                .foregroundStyle(isSelected ? .white : Theme.Colors.textPrimary)
                .padding(.horizontal, Theme.Spacing.md)
                .frame(minHeight: 48)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(isSelected ? Theme.Colors.primary : Theme.Colors.surface)
                )
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.4 : 1)
    }
}

// MARK: - Flow Layout

struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = layout(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = layout(proposal: proposal, subviews: subviews)
        for (index, frame) in result.frames.enumerated() {
            subviews[index].place(at: CGPoint(x: bounds.minX + frame.minX, y: bounds.minY + frame.minY), proposal: .init(frame.size))
        }
    }

    private func layout(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, frames: [CGRect]) {
        let maxWidth = proposal.width ?? .infinity
        var frames: [CGRect] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            frames.append(CGRect(origin: CGPoint(x: x, y: y), size: size))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        let totalHeight = y + rowHeight
        return (CGSize(width: maxWidth, height: totalHeight), frames)
    }
}
