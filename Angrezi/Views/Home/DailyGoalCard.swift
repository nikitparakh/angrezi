import SwiftUI

struct DailyGoalCard: View {
    let progress: Double
    let minutesCompleted: Int
    let minutesGoal: Int

    var body: some View {
        HStack(spacing: Theme.Spacing.lg) {
            CircularProgress(
                progress: progress,
                lineWidth: 8,
                size: 72,
                foregroundColor: progress >= 1.0 ? Theme.Colors.success : Theme.Colors.primary
            )
            .overlay {
                VStack(spacing: 0) {
                    Text("\(Int(progress * 100))")
                        .font(.system(size: 18, weight: .bold, design: .rounded))
                    Text("%")
                        .font(.system(size: 11, weight: .medium, design: .rounded))
                }
                .foregroundStyle(Theme.Colors.textPrimary)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text("आज का लक्ष्य")
                    .font(.system(size: 18, weight: .semibold, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)

                Text("Today's Goal")
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)

                Text("\(minutesCompleted)/\(minutesGoal) मिनट")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(progress >= 1.0 ? Theme.Colors.success : Theme.Colors.primary)
            }

            Spacer()
        }
        .padding(Theme.Spacing.cardPadding)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }
}

#Preview {
    VStack {
        DailyGoalCard(progress: 0.6, minutesCompleted: 9, minutesGoal: 15)
        DailyGoalCard(progress: 1.0, minutesCompleted: 15, minutesGoal: 15)
    }
    .padding()
    .background(Theme.Colors.background)
}
