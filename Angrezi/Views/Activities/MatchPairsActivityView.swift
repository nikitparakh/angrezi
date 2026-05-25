import SwiftUI

struct MatchPairsActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var selectedLeft: String?
    @State private var selectedRight: String?
    @State private var matchedPairs: Set<String> = []
    @State private var wrongPair: String?
    @State private var attempts = 0
    @State private var shuffledRight: [String] = []

    private var pairs: [MatchPair] {
        activity.content.pairs ?? []
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            Spacer()

            HStack(alignment: .top, spacing: Theme.Spacing.md) {
                // Left column (English)
                VStack(spacing: Theme.Spacing.sm) {
                    ForEach(pairs, id: \.leftEn) { pair in
                        PairCell(
                            text: pair.leftEn,
                            isSelected: selectedLeft == pair.leftEn,
                            isMatched: matchedPairs.contains(pair.leftEn),
                            isWrong: wrongPair == pair.leftEn
                        ) {
                            guard !matchedPairs.contains(pair.leftEn) else { return }
                            selectedLeft = pair.leftEn
                            tryMatch()
                        }
                    }
                }

                // Right column (Hindi) - shuffled
                VStack(spacing: Theme.Spacing.sm) {
                    ForEach(shuffledRight, id: \.self) { text in
                        PairCell(
                            text: text,
                            isSelected: selectedRight == text,
                            isMatched: isRightMatched(text),
                            isWrong: wrongPair == text
                        ) {
                            guard !isRightMatched(text) else { return }
                            selectedRight = text
                            tryMatch()
                        }
                    }
                }
            }
            .padding(.horizontal, Theme.Spacing.sm)

            Spacer()
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
        .onAppear {
            shuffledRight = pairs.map(\.rightHi).shuffled()
        }
    }

    private func isRightMatched(_ text: String) -> Bool {
        pairs.first(where: { $0.rightHi == text && matchedPairs.contains($0.leftEn) }) != nil
    }

    private func tryMatch() {
        guard let left = selectedLeft, let right = selectedRight else { return }
        attempts += 1

        let correct = pairs.first(where: { $0.leftEn == left })?.rightHi == right
        if correct {
            withAnimation(.easeInOut(duration: 0.3)) { matchedPairs.insert(left) }
            selectedLeft = nil
            selectedRight = nil
            if matchedPairs.count == pairs.count {
                completeActivity()
            }
        } else {
            wrongPair = left
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                withAnimation { wrongPair = nil }
                selectedLeft = nil
                selectedRight = nil
            }
        }
    }

    private func completeActivity() {
        let accuracy = Double(pairs.count) / Double(max(attempts, 1))
        let earned = Int(Double(activity.points) * min(accuracy, 1.0))
        let feedback = accuracy >= 0.8
            ? (activity.feedback?.correct?.displayHindi ?? "शाबाश!")
            : (activity.feedback?.incorrect?.displayHindi ?? "अच्छा प्रयास!")
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            onComplete(ActivityScore(
                isCorrect: true,
                pointsEarned: earned,
                maxPoints: activity.points,
                feedback: feedback
            ))
        }
    }
}

// MARK: - Pair Cell

private struct PairCell: View {
    let text: String
    let isSelected: Bool
    let isMatched: Bool
    let isWrong: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(text)
                .font(Theme.Typography.body)
                .foregroundStyle(foreground)
                .frame(maxWidth: .infinity, minHeight: 48)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(background)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .stroke(border, lineWidth: 2)
                )
        }
        .buttonStyle(.plain)
        .disabled(isMatched)
    }

    private var background: Color {
        if isMatched { return Theme.Colors.success.opacity(0.15) }
        if isWrong { return Theme.Colors.warning.opacity(0.15) }
        if isSelected { return Theme.Colors.primary.opacity(0.1) }
        return Theme.Colors.surface
    }

    private var border: Color {
        if isMatched { return Theme.Colors.success }
        if isWrong { return Theme.Colors.warning }
        if isSelected { return Theme.Colors.primary }
        return Theme.Colors.surface
    }

    private var foreground: Color {
        if isMatched { return Theme.Colors.success }
        return Theme.Colors.textPrimary
    }
}
