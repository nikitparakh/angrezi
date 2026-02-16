import SwiftUI

struct DialogueActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var visibleTurnCount = 1

    private var turns: [DialogueTurn] {
        activity.content.turns ?? []
    }

    private var userRole: String {
        activity.content.userRole ?? "user"
    }

    private var allTurnsVisible: Bool {
        visibleTurnCount >= turns.count
    }

    var body: some View {
        VStack(spacing: 0) {
            InstructionHeader(text: activity.instructionHi)
                .padding(.bottom, Theme.Spacing.md)

            // Chat area
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(spacing: Theme.Spacing.md) {
                        ForEach(Array(turns.prefix(visibleTurnCount).enumerated()), id: \.offset) { index, turn in
                            ChatBubble(turn: turn, isUser: turn.characterId == userRole)
                                .id(index)
                                .transition(.move(edge: .bottom).combined(with: .opacity))
                        }
                    }
                    .padding(.horizontal, Theme.Spacing.sm)
                    .padding(.vertical, Theme.Spacing.md)
                }
                .onChange(of: visibleTurnCount) { _, newValue in
                    withAnimation {
                        proxy.scrollTo(newValue - 1, anchor: .bottom)
                    }
                }
            }

            Spacer()

            // Action button
            if allTurnsVisible {
                LargeButton("पूरा हुआ! (Complete)", icon: "checkmark", style: .success) {
                    onComplete(ActivityScore(
                        isCorrect: true,
                        pointsEarned: activity.points,
                        maxPoints: activity.points,
                        feedback: activity.feedback?.correct?.displayHindi ?? "बातचीत पूरी हुई!"
                    ))
                }
                .padding(.horizontal, Theme.Spacing.md)
            } else {
                LargeButton("अगला (Next)", icon: "arrow.right") {
                    withAnimation(.spring(duration: 0.4)) {
                        visibleTurnCount += 1
                    }
                }
                .padding(.horizontal, Theme.Spacing.md)
            }
        }
        .padding(.vertical, Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }
}

// MARK: - Chat Bubble

private struct ChatBubble: View {
    let turn: DialogueTurn
    let isUser: Bool

    var body: some View {
        HStack {
            if isUser { Spacer(minLength: 48) }

            VStack(alignment: isUser ? .trailing : .leading, spacing: Theme.Spacing.xs) {
                Text(turn.textEn)
                    .font(Theme.Typography.body)
                    .foregroundStyle(isUser ? .white : Theme.Colors.textPrimary)

                Text(turn.textHi)
                    .font(Theme.Typography.callout)
                    .foregroundStyle(isUser ? .white.opacity(0.8) : Theme.Colors.textSecondary)

                if let translit = turn.transliteration, !translit.isEmpty {
                    Text(translit)
                        .font(Theme.Typography.caption)
                        .foregroundStyle(isUser ? .white.opacity(0.6) : Theme.Colors.textSecondary.opacity(0.7))
                }
            }
            .padding(Theme.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(isUser ? Theme.Colors.primary : Theme.Colors.surface)
            )

            if !isUser { Spacer(minLength: 48) }
        }
    }
}
