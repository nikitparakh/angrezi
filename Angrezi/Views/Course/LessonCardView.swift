import SwiftUI

struct LessonCardView: View {
    let lesson: Lesson
    let isCompleted: Bool
    let bestScore: Int
    let isAvailable: Bool

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Status icon
            ZStack {
                Circle()
                    .fill(statusColor.opacity(0.12))
                    .frame(width: 44, height: 44)

                Image(systemName: statusIcon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(statusColor)
            }

            VStack(alignment: .leading, spacing: 3) {
                Text(lesson.titleHi)
                    .font(.system(size: 16, weight: .semibold, design: .rounded))
                    .foregroundStyle(isAvailable ? Theme.Colors.textPrimary : Theme.Colors.textSecondary)
                    .lineLimit(1)

                Text(lesson.titleEn)
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .lineLimit(1)

                HStack(spacing: Theme.Spacing.sm) {
                    Label("\(lesson.estimatedMinutes) मिनट", systemImage: "clock")
                    Label("+\(lesson.xpReward) XP", systemImage: "star.fill")
                }
                .font(.system(size: 11, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
            }

            Spacer()

            if isAvailable && !isCompleted {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
        }
        .padding(Theme.Spacing.cardPadding)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: 12))
        .opacity(isAvailable ? 1.0 : 0.5)
    }

    private var statusIcon: String {
        if isCompleted { return "checkmark.circle.fill" }
        if isAvailable { return "play.circle.fill" }
        return "lock.fill"
    }

    private var statusColor: Color {
        if isCompleted { return Theme.Colors.success }
        if isAvailable { return Theme.Colors.primary }
        return Theme.Colors.textSecondary.opacity(0.5)
    }
}
