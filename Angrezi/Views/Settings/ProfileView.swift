import SwiftUI
import SwiftData

struct ProfileView: View {
    @Environment(ProgressService.self) private var progressService
    @Environment(ContentService.self) private var contentService
    @Environment(StreakService.self) private var streakService

    @State private var profile: UserProfile?
    @State private var currentStreak: Int = 0
    @State private var earnedAchievements: [Achievement] = []

    // All possible achievements for the badge gallery
    private let allBadges: [BadgeDefinition] = [
        BadgeDefinition(id: "first_lesson", icon: "star.fill", titleHindi: "पहला कदम", titleEnglish: "First Step", descriptionHindi: "पहला पाठ पूरा करें"),
        BadgeDefinition(id: "streak_7", icon: "flame.fill", titleHindi: "साप्ताहिक योद्धा", titleEnglish: "Week Warrior", descriptionHindi: "7 दिन की स्ट्रीक"),
        BadgeDefinition(id: "streak_30", icon: "flame.circle.fill", titleHindi: "मासिक चैंपियन", titleEnglish: "Month Champion", descriptionHindi: "30 दिन की स्ट्रीक"),
        BadgeDefinition(id: "words_50", icon: "text.book.closed.fill", titleHindi: "शब्द संग्रह", titleEnglish: "Word Collector", descriptionHindi: "50 शब्द सीखें"),
        BadgeDefinition(id: "words_100", icon: "books.vertical.fill", titleHindi: "शब्द विशेषज्ञ", titleEnglish: "Word Expert", descriptionHindi: "100 शब्द सीखें"),
        BadgeDefinition(id: "xp_500", icon: "trophy.fill", titleHindi: "XP मास्टर", titleEnglish: "XP Master", descriptionHindi: "500 XP अर्जित करें"),
        BadgeDefinition(id: "xp_1000", icon: "medal.fill", titleHindi: "XP चैंपियन", titleEnglish: "XP Champion", descriptionHindi: "1000 XP अर्जित करें"),
        BadgeDefinition(id: "lessons_10", icon: "book.fill", titleHindi: "पाठ प्रेमी", titleEnglish: "Lesson Lover", descriptionHindi: "10 पाठ पूरे करें"),
        BadgeDefinition(id: "lessons_25", icon: "graduationcap.fill", titleHindi: "विद्वान", titleEnglish: "Scholar", descriptionHindi: "25 पाठ पूरे करें"),
        BadgeDefinition(id: "perfect_score", icon: "checkmark.seal.fill", titleHindi: "परफेक्ट", titleEnglish: "Perfect Score", descriptionHindi: "पाठ में 100% स्कोर"),
        BadgeDefinition(id: "night_owl", icon: "moon.stars.fill", titleHindi: "रात का उल्लू", titleEnglish: "Night Owl", descriptionHindi: "रात 10 बजे के बाद अभ्यास"),
        BadgeDefinition(id: "early_bird", icon: "sunrise.fill", titleHindi: "सुबह का पक्षी", titleEnglish: "Early Bird", descriptionHindi: "सुबह 6 बजे से पहले अभ्यास"),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.lg) {
                profileHeader
                statsGrid
                achievementsSection
            }
            .padding(Theme.Layout.screenPadding)
        }
        .background(Theme.Colors.background)
        .navigationTitle("मेरा प्रोफ़ाइल (My Profile)")
        .navigationBarTitleDisplayMode(.large)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink(value: Route.settings) {
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(Theme.Colors.primary)
                        .frame(width: 48, height: 48)
                }
            }
        }
        .onAppear {
            loadData()
        }
    }

    // MARK: - Profile Header

    private var profileHeader: some View {
        VStack(spacing: Theme.Spacing.md) {
            // Avatar
            ZStack {
                Circle()
                    .fill(
                        LinearGradient(
                            colors: [Theme.Colors.primary, Theme.Colors.primary.opacity(0.6)],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 96, height: 96)

                Text(avatarInitial)
                    .font(.system(size: 40, weight: .bold, design: .rounded))
                    .foregroundStyle(.white)
            }
            .shadow(color: Theme.Colors.primary.opacity(0.3), radius: 12, y: 4)

            // Name
            VStack(spacing: Theme.Spacing.xs) {
                Text(profile?.displayName.isEmpty == false ? profile!.displayName : "सीखने वाला")
                    .font(Theme.Typography.title)
                    .foregroundStyle(Theme.Colors.textPrimary)

                if let profile, let lastActive = Optional(profile.lastActiveAt) {
                    Text("अंतिम अभ्यास: \(lastActive.formatted(.relative(presentation: .named)))")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }

            // XP badge
            if let profile {
                HStack(spacing: Theme.Spacing.sm) {
                    Image(systemName: "star.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(Theme.Colors.warning)

                    Text("\(profile.totalXP) XP")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.warning)
                }
                .padding(.horizontal, Theme.Spacing.lg)
                .padding(.vertical, Theme.Spacing.sm)
                .background(
                    Capsule()
                        .fill(Theme.Colors.warning.opacity(0.12))
                )
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.lg)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }

    // MARK: - Stats Grid

    private var statsGrid: some View {
        VStack(spacing: Theme.Spacing.md) {
            HStack(spacing: Theme.Spacing.md) {
                ProfileStatCard(
                    icon: "star.fill",
                    value: "\(profile?.totalXP ?? 0)",
                    label: "कुल XP (Total XP)",
                    color: Theme.Colors.warning
                )

                ProfileStatCard(
                    icon: "book.closed.fill",
                    value: "\(profile?.lessonsCompleted ?? 0)",
                    label: "पाठ पूरे (Lessons Done)",
                    color: Theme.Colors.primary
                )
            }

            HStack(spacing: Theme.Spacing.md) {
                ProfileStatCard(
                    icon: "flame.fill",
                    value: "\(currentStreak)",
                    label: "दिन स्ट्रीक (Day Streak)",
                    color: Theme.Colors.error,
                    emoji: currentStreak > 0 ? "🔥" : nil
                )

                ProfileStatCard(
                    icon: "textformat.abc",
                    value: "\(profile?.wordsLearned ?? 0)",
                    label: "शब्द सीखे (Words Learned)",
                    color: Theme.Colors.success
                )
            }

            // Time spent card (full width)
            HStack(spacing: Theme.Spacing.md) {
                ZStack {
                    Circle()
                        .fill(Theme.Colors.secondary.opacity(0.1))
                        .frame(width: 48, height: 48)

                    Image(systemName: "clock.fill")
                        .font(.system(size: 22))
                        .foregroundStyle(Theme.Colors.secondary)
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text("\(profile?.totalMinutes ?? 0) मिनट")
                        .font(.system(size: 22, weight: .bold, design: .rounded))
                        .foregroundStyle(Theme.Colors.textPrimary)

                    Text("कुल अभ्यास समय (Total Practice Time)")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }

                Spacer()
            }
            .padding(Theme.Layout.cardPadding)
            .background(Theme.Colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
            .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
        }
    }

    // MARK: - Achievements Section

    private var achievementsSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.md) {
            HStack {
                Text("उपलब्धियां (Achievements)")
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.textPrimary)

                Spacer()

                Text("\(earnedAchievements.count)/\(allBadges.count)")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }

            let columns = [
                GridItem(.flexible(), spacing: Theme.Spacing.md),
                GridItem(.flexible(), spacing: Theme.Spacing.md),
                GridItem(.flexible(), spacing: Theme.Spacing.md),
            ]

            LazyVGrid(columns: columns, spacing: Theme.Spacing.md) {
                ForEach(allBadges) { badge in
                    let isUnlocked = earnedAchievements.contains { $0.achievementId == badge.id }
                    AchievementBadgeView(badge: badge, isUnlocked: isUnlocked)
                }
            }
        }
        .padding(Theme.Layout.cardPadding)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }

    // MARK: - Helpers

    private var avatarInitial: String {
        if let name = profile?.displayName, !name.isEmpty {
            return String(name.prefix(1)).uppercased()
        }
        return "S"
    }

    private func loadData() {
        profile = progressService.getOrCreateProfile()
        currentStreak = streakService.currentStreak()

        // Load earned achievements from SwiftData via the model context
        // The achievements are stored as @Model objects; ProgressService can query them
        // For now, we use the profile stats to determine which achievements should show as earned
        earnedAchievements = computeEarnedAchievements()
    }

    private func computeEarnedAchievements() -> [Achievement] {
        guard let profile else { return [] }
        var achievements: [Achievement] = []

        if profile.lessonsCompleted >= 1 {
            achievements.append(makeAchievement("first_lesson"))
        }
        if currentStreak >= 7 {
            achievements.append(makeAchievement("streak_7"))
        }
        if currentStreak >= 30 {
            achievements.append(makeAchievement("streak_30"))
        }
        if profile.wordsLearned >= 50 {
            achievements.append(makeAchievement("words_50"))
        }
        if profile.wordsLearned >= 100 {
            achievements.append(makeAchievement("words_100"))
        }
        if profile.totalXP >= 500 {
            achievements.append(makeAchievement("xp_500"))
        }
        if profile.totalXP >= 1000 {
            achievements.append(makeAchievement("xp_1000"))
        }
        if profile.lessonsCompleted >= 10 {
            achievements.append(makeAchievement("lessons_10"))
        }
        if profile.lessonsCompleted >= 25 {
            achievements.append(makeAchievement("lessons_25"))
        }

        return achievements
    }

    private func makeAchievement(_ id: String) -> Achievement {
        let badge = allBadges.first { $0.id == id }
        return Achievement(
            achievementId: id,
            titleHindi: badge?.titleHindi ?? "",
            titleEnglish: badge?.titleEnglish ?? "",
            descriptionHindi: badge?.descriptionHindi ?? "",
            iconName: badge?.icon ?? "star.fill"
        )
    }
}

// MARK: - Profile Stat Card

private struct ProfileStatCard: View {
    let icon: String
    let value: String
    let label: String
    let color: Color
    var emoji: String? = nil

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            // Icon area
            ZStack {
                Circle()
                    .fill(color.opacity(0.12))
                    .frame(width: 48, height: 48)

                if let emoji {
                    Text(emoji)
                        .font(.system(size: 24))
                } else {
                    Image(systemName: icon)
                        .font(.system(size: 22))
                        .foregroundStyle(color)
                }
            }

            Text(value)
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

            Text(label)
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
                .minimumScaleFactor(0.8)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.md)
        .padding(.horizontal, Theme.Spacing.sm)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
        .shadow(color: .black.opacity(0.05), radius: 8, y: 2)
    }
}

// MARK: - Achievement Badge View

private struct AchievementBadgeView: View {
    let badge: BadgeDefinition
    let isUnlocked: Bool

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            ZStack {
                Circle()
                    .fill(
                        isUnlocked
                            ? Theme.Colors.primary.opacity(0.15)
                            : Theme.Colors.textSecondary.opacity(0.08)
                    )
                    .frame(width: 56, height: 56)

                Image(systemName: badge.icon)
                    .font(.system(size: 24))
                    .foregroundStyle(
                        isUnlocked
                            ? Theme.Colors.primary
                            : Theme.Colors.textSecondary.opacity(0.3)
                    )

                if !isUnlocked {
                    // Lock overlay
                    Circle()
                        .fill(.ultraThinMaterial)
                        .frame(width: 56, height: 56)

                    Image(systemName: "lock.fill")
                        .font(.system(size: 16))
                        .foregroundStyle(Theme.Colors.textSecondary.opacity(0.5))
                }
            }

            VStack(spacing: 1) {
                Text(badge.titleHindi)
                    .font(.system(size: 11, weight: .semibold, design: .rounded))
                    .foregroundStyle(
                        isUnlocked
                            ? Theme.Colors.textPrimary
                            : Theme.Colors.textSecondary.opacity(0.5)
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)

                Text(badge.titleEnglish)
                    .font(.system(size: 10, weight: .regular, design: .rounded))
                    .foregroundStyle(
                        isUnlocked
                            ? Theme.Colors.textSecondary
                            : Theme.Colors.textSecondary.opacity(0.3)
                    )
                    .lineLimit(1)
                    .minimumScaleFactor(0.7)
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.sm)
    }
}

// MARK: - Badge Definition

private struct BadgeDefinition: Identifiable {
    let id: String
    let icon: String
    let titleHindi: String
    let titleEnglish: String
    let descriptionHindi: String
}

#Preview {
    NavigationStack {
        ProfileView()
    }
}
