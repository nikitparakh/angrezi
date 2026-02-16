import SwiftUI

struct ModuleCardView: View {
    let module: Module
    let isUnlocked: Bool
    let completionPercentage: Double

    var body: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("मॉड्यूल \(module.moduleNumber)")
                        .font(.system(size: 12, weight: .semibold, design: .rounded))
                        .foregroundStyle(isUnlocked ? Theme.Colors.primary : Theme.Colors.textSecondary)

                    Text(module.titleHi)
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundStyle(isUnlocked ? Theme.Colors.textPrimary : Theme.Colors.textSecondary)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)

                    Text(module.titleEn)
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }

                Spacer()

                if !isUnlocked {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(Theme.Colors.textSecondary.opacity(0.5))
                } else {
                    Image(systemName: "chevron.right")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }

            if isUnlocked {
                HStack(spacing: Theme.Spacing.sm) {
                    ProgressBar(progress: completionPercentage, height: 6)

                    Text("\(module.totalLessons ?? module.lessons.count) पाठ")
                        .font(.system(size: 12, weight: .medium, design: .rounded))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }
        }
        .padding(Theme.Spacing.cardPadding)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .opacity(isUnlocked ? 1.0 : 0.6)
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }
}
