import SwiftUI

struct StreakBadgeView: View {
    let currentStreak: Int
    let hasPracticedToday: Bool

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Fire icon
            ZStack {
                Circle()
                    .fill(hasPracticedToday ? Theme.Colors.warning.opacity(0.15) : Theme.Colors.surface)
                    .frame(width: 56, height: 56)

                Text("🔥")
                    .font(.system(size: 28))
            }

            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 4) {
                    Text("\(currentStreak)")
                        .font(.system(size: 24, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.warning)

                    Text(currentStreak == 1 ? "दिन" : "दिन")
                        .font(.system(size: 16, weight: .medium, design: .rounded))
                        .foregroundStyle(Theme.Colors.textPrimary)
                }

                Text(hasPracticedToday
                     ? "आज का अभ्यास पूरा! (Done for today!)"
                     : "आज अभ्यास करें! (Practice today!)")
                    .font(.system(size: 13, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)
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
        StreakBadgeView(currentStreak: 7, hasPracticedToday: true)
        StreakBadgeView(currentStreak: 3, hasPracticedToday: false)
    }
    .padding()
    .background(Theme.Colors.background)
}
