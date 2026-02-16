import SwiftUI

// MARK: - Learning Goal

enum LearningGoal: String, CaseIterable, Identifiable {
    case school
    case doctor
    case social
    case work

    var id: String { rawValue }

    var hindiLabel: String {
        switch self {
        case .school: "बच्चों की पढ़ाई"
        case .doctor: "डॉक्टर से बात"
        case .social: "समाज में"
        case .work: "नौकरी के लिए"
        }
    }

    var englishLabel: String {
        switch self {
        case .school: "Children's education"
        case .doctor: "Talk to doctors"
        case .social: "Social situations"
        case .work: "For work"
        }
    }

    var iconName: String {
        switch self {
        case .school: "book.fill"
        case .doctor: "heart.text.clipboard.fill"
        case .social: "person.3.fill"
        case .work: "briefcase.fill"
        }
    }
}

// MARK: - GoalSelectionView

struct GoalSelectionView: View {
    @Binding var selectedGoals: Set<LearningGoal>

    @State private var contentOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            // Title
            Text("आप अंग्रेज़ी क्यों सीखना चाहते हैं?")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.lg)

            Text("Why do you want to learn English?")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.xs)

            // Instruction
            Text("एक या ज़्यादा चुनें (Select one or more)")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.md)

            // Goal cards grid
            LazyVGrid(
                columns: [
                    GridItem(.flexible(), spacing: Theme.Spacing.md),
                    GridItem(.flexible(), spacing: Theme.Spacing.md)
                ],
                spacing: Theme.Spacing.md
            ) {
                ForEach(LearningGoal.allCases) { goal in
                    GoalCard(
                        goal: goal,
                        isSelected: selectedGoals.contains(goal),
                        action: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                if selectedGoals.contains(goal) {
                                    selectedGoals.remove(goal)
                                } else {
                                    selectedGoals.insert(goal)
                                }
                            }
                        }
                    )
                }
            }
            .padding(.top, Theme.Spacing.xl)
            .opacity(contentOpacity)

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            withAnimation(.easeOut(duration: 0.4).delay(0.1)) {
                contentOpacity = 1.0
            }
        }
    }
}

// MARK: - Goal Card

private struct GoalCard: View {
    let goal: LearningGoal
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: Theme.Spacing.md) {
                Image(systemName: goal.iconName)
                    .font(.system(size: 36))
                    .foregroundStyle(isSelected ? .white : Theme.Colors.primary)

                VStack(spacing: Theme.Spacing.xs) {
                    Text(goal.hindiLabel)
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(isSelected ? .white : Theme.Colors.textPrimary)
                        .multilineTextAlignment(.center)

                    Text(goal.englishLabel)
                        .font(.system(size: 12, weight: .regular, design: .rounded))
                        .foregroundStyle(isSelected ? .white.opacity(0.8) : Theme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(minHeight: 130)
            .padding(Theme.Spacing.md)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(isSelected ? Theme.Colors.primary : Theme.Colors.surface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .strokeBorder(
                        isSelected ? Theme.Colors.primary : Theme.Colors.textSecondary.opacity(0.15),
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .shadow(
                color: isSelected ? Theme.Colors.primary.opacity(0.3) : .black.opacity(0.06),
                radius: isSelected ? 8 : 4,
                x: 0,
                y: isSelected ? 4 : 2
            )
            .scaleEffect(isSelected ? 1.02 : 1.0)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(goal.hindiLabel), \(goal.englishLabel)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selectedGoals: Set<LearningGoal> = [.school]

        var body: some View {
            GoalSelectionView(selectedGoals: $selectedGoals)
                .padding(.horizontal, Theme.Layout.screenPadding)
                .background(Theme.Colors.background)
        }
    }

    return PreviewWrapper()
}
