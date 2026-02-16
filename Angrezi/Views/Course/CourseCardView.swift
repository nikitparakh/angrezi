import SwiftUI

struct CourseCardView: View {
    let course: Course
    let isUnlocked: Bool
    let completionPercentage: Double

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Progress ring
            CircularProgress(
                progress: completionPercentage,
                lineWidth: 5,
                size: 52,
                foregroundColor: isUnlocked ? Theme.Colors.primary : Theme.Colors.textSecondary.opacity(0.3)
            )
            .overlay {
                if !isUnlocked {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.Colors.textSecondary)
                } else {
                    Text("\(Int(completionPercentage * 100))%")
                        .font(.system(size: 12, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.textPrimary)
                }
            }

            VStack(alignment: .leading, spacing: 4) {
                // CEFR badge
                Text(course.cefrLevel ?? "A1")
                    .font(.system(size: 11, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 2)
                    .background(isUnlocked ? Theme.Colors.primary : Theme.Colors.textSecondary.opacity(0.4))
                    .clipShape(Capsule())

                Text(course.titleHi)
                    .font(.system(size: 17, weight: .semibold, design: .rounded))
                    .foregroundStyle(isUnlocked ? Theme.Colors.textPrimary : Theme.Colors.textSecondary)
                    .lineLimit(1)

                Text(course.titleEn)
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .lineLimit(1)
            }

            Spacer()

            if isUnlocked {
                Image(systemName: "chevron.right")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
        }
        .padding(Theme.Spacing.cardPadding)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .opacity(isUnlocked ? 1.0 : 0.6)
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }
}
