import SwiftUI

struct PictureMatchActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var selectedIndices: Set<Int> = []
    @State private var matchedIndices: Set<Int> = []
    @State private var hasChecked = false

    private var items: [PictureItem] {
        activity.content.items ?? []
    }

    private let sfSymbols = [
        "star.fill", "heart.fill", "moon.fill", "sun.max.fill",
        "leaf.fill", "flame.fill", "drop.fill", "bolt.fill",
        "cloud.fill", "snowflake", "bird.fill", "fish.fill"
    ]

    private let columns = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12)
    ]

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            ScrollView {
                LazyVGrid(columns: columns, spacing: Theme.Spacing.md) {
                    ForEach(Array(items.enumerated()), id: \.offset) { index, item in
                        PictureCard(
                            word: item.word,
                            symbol: sfSymbols[index % sfSymbols.count],
                            isSelected: selectedIndices.contains(index),
                            isMatched: matchedIndices.contains(index)
                        ) {
                            guard !hasChecked, !matchedIndices.contains(index) else { return }
                            toggleSelection(index)
                        }
                    }
                }
                .padding(.horizontal, Theme.Spacing.sm)
            }

            Spacer()

            CheckButton(isDisabled: selectedIndices.isEmpty || hasChecked) {
                check()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func toggleSelection(_ index: Int) {
        if selectedIndices.contains(index) {
            selectedIndices.remove(index)
        } else {
            selectedIndices.insert(index)
        }
    }

    private func check() {
        withAnimation(.easeInOut(duration: 0.3)) {
            hasChecked = true
            matchedIndices = selectedIndices
        }

        // Validate: check if selected items match the correct ones
        let correctIndices: Set<Int>
        if let indices = activity.content.correctItemIndices {
            correctIndices = Set(indices)
        } else {
            // Fallback: items with isCorrect flag
            correctIndices = Set(items.enumerated().compactMap { index, item in
                item.isCorrect == true ? index : nil
            })
        }

        let isCorrect = !correctIndices.isEmpty ? selectedIndices == correctIndices : true
        let earned = isCorrect ? activity.points : 0
        let feedback = isCorrect
            ? (activity.feedback?.correct?.displayHindi ?? "अच्छा काम!")
            : (activity.feedback?.incorrect?.displayHindi ?? "फिर से कोशिश करें")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            onComplete(ActivityScore(
                isCorrect: isCorrect,
                pointsEarned: earned,
                maxPoints: activity.points,
                feedback: feedback
            ))
        }
    }
}

// MARK: - Picture Card

private struct PictureCard: View {
    let word: String
    let symbol: String
    let isSelected: Bool
    let isMatched: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: Theme.Spacing.sm) {
                Image(systemName: symbol)
                    .font(.system(size: 36))
                    .foregroundStyle(isMatched ? Theme.Colors.success : Theme.Colors.primary)
                    .frame(height: 48)

                Text(word)
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .lineLimit(2)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(Theme.Spacing.md)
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
    }

    private var background: Color {
        if isMatched { return Theme.Colors.success.opacity(0.12) }
        if isSelected { return Theme.Colors.primary.opacity(0.1) }
        return Theme.Colors.surface
    }

    private var border: Color {
        if isMatched { return Theme.Colors.success }
        if isSelected { return Theme.Colors.primary }
        return .clear
    }
}
