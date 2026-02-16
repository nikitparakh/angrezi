import SwiftUI

struct HomeView: View {
    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService
    @Environment(StreakService.self) private var streakService
    @State private var viewModel: HomeViewModel?

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.lg) {
                // Greeting
                greetingSection

                // Daily Goal
                if let vm = viewModel {
                    DailyGoalCard(
                        progress: vm.dailyGoalProgress,
                        minutesCompleted: vm.todayMinutes,
                        minutesGoal: vm.dailyGoalMinutes
                    )
                }

                // Streak
                if let vm = viewModel {
                    StreakBadgeView(
                        currentStreak: vm.currentStreak,
                        hasPracticedToday: vm.hasPracticedToday
                    )
                }

                // Continue Lesson
                if let vm = viewModel, let lessonTitle = vm.continueLessonTitle {
                    ContinueLessonCard(
                        lessonTitle: lessonTitle,
                        courseId: vm.continueCourseId ?? "",
                        moduleId: vm.continueModuleId ?? "",
                        lessonId: vm.continueLessonId ?? ""
                    )
                }

                // Stats
                if let vm = viewModel {
                    statsSection(vm: vm)
                }
            }
            .padding(Theme.Spacing.screenPadding)
        }
        .background(Theme.Colors.background)
        .onAppear {
            if viewModel == nil {
                viewModel = HomeViewModel(
                    progressService: progressService,
                    streakService: streakService,
                    contentService: contentService
                )
            }
            viewModel?.loadData()
        }
    }

    private var greetingSection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(greetingText)
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("आज कुछ नया सीखें! (Learn something new today!)")
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var greetingText: String {
        let hour = Calendar.current.component(.hour, from: Date())
        switch hour {
        case 5..<12: return "सुप्रभात! ☀️"
        case 12..<17: return "नमस्ते! 🙏"
        case 17..<21: return "शुभ संध्या! 🌅"
        default: return "शुभ रात्रि! 🌙"
        }
    }

    private func statsSection(vm: HomeViewModel) -> some View {
        HStack(spacing: Theme.Spacing.md) {
            StatCard(value: "\(vm.totalXP)", label: "XP", icon: "star.fill", color: Theme.Colors.warning)
            StatCard(value: "\(vm.wordsLearned)", label: "शब्द", icon: "textformat", color: Theme.Colors.success)
            StatCard(value: "\(vm.lessonsCompleted)", label: "पाठ", icon: "book.fill", color: Theme.Colors.primary)
        }
    }
}

private struct StatCard: View {
    let value: String
    let label: String
    let icon: String
    let color: Color

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(color)
            Text(value)
                .font(.system(size: 20, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
            Text(label)
                .font(.system(size: 12, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.md)
        .background(Theme.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius))
    }
}
