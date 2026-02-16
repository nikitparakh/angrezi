import SwiftUI

struct LessonIntroView: View {
    let lesson: Lesson
    let onStart: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Lesson icon
            Image(systemName: "book.circle.fill")
                .font(.system(size: 72))
                .foregroundStyle(Theme.Colors.primary)
                .padding(.bottom, Theme.Spacing.lg)

            // Title (Hindi primary)
            Text(lesson.titleHi)
                .font(Theme.Typography.largeTitle)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            Text(lesson.titleEn)
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.xs)

            // Description
            if let descHi = lesson.descriptionHi {
                Text(descHi)
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .multilineTextAlignment(.center)
                    .padding(.top, Theme.Spacing.md)
                    .padding(.horizontal, Theme.Spacing.lg)
            }

            // Objectives list
            if let objectives = lesson.objectives, !objectives.isEmpty {
                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    Text("आप क्या सीखेंगे (What you'll learn)")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .padding(.bottom, Theme.Spacing.xs)

                    ForEach(objectives, id: \.self) { objective in
                        HStack(alignment: .top, spacing: Theme.Spacing.sm) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.system(size: 16))
                                .foregroundStyle(Theme.Colors.success)

                            Text(objective)
                                .font(Theme.Typography.callout)
                                .foregroundStyle(Theme.Colors.textPrimary)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(Theme.Spacing.md)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                )
                .padding(.top, Theme.Spacing.lg)
            }

            // Activity count and XP reward
            HStack(spacing: Theme.Spacing.xl) {
                // Activity count
                HStack(spacing: Theme.Spacing.sm) {
                    Image(systemName: "list.bullet.circle.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(Theme.Colors.primary)

                    Text("\(lesson.activities.count) गतिविधियाँ")
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)
                }

                // XP reward
                HStack(spacing: Theme.Spacing.sm) {
                    Image(systemName: "star.circle.fill")
                        .font(.system(size: 24))
                        .foregroundStyle(Theme.Colors.warning)

                    Text("+\(lesson.xpReward) XP")
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)
                }
            }
            .padding(.top, Theme.Spacing.lg)

            // Estimated time
            HStack(spacing: Theme.Spacing.xs) {
                Image(systemName: "clock")
                    .font(.system(size: 14))
                    .foregroundStyle(Theme.Colors.textSecondary)

                Text("~\(lesson.estimatedMinutes) मिनट")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            .padding(.top, Theme.Spacing.sm)

            Spacer()

            // Start button
            LargeButton(
                "शुरू करें (Start)",
                icon: "play.fill",
                action: onStart
            )
            .padding(.bottom, Theme.Spacing.xl)
        }
        .padding(.horizontal, Theme.Layout.screenPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}
