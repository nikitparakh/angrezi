import SwiftUI

struct RootView: View {
    @Environment(AppRouter.self) private var router

    var body: some View {
        @Bindable var router = router

        TabView(selection: $router.selectedTab) {
            // Home Tab
            NavigationStack(path: $router.homePath) {
                HomeView()
                    .navigationDestination(for: Route.self) { route in
                        routeDestination(route)
                    }
            }
            .tag(TabRoute.home)
            .tabItem {
                Label(TabRoute.home.titleHindi, systemImage: TabRoute.home.iconName)
            }

            // Learn Tab
            NavigationStack(path: $router.learnPath) {
                CourseListView()
                    .navigationDestination(for: Route.self) { route in
                        routeDestination(route)
                    }
            }
            .tag(TabRoute.learn)
            .tabItem {
                Label(TabRoute.learn.titleHindi, systemImage: TabRoute.learn.iconName)
            }

            // Review Tab
            NavigationStack(path: $router.reviewPath) {
                ReviewPlaceholderView()
                    .navigationDestination(for: Route.self) { route in
                        routeDestination(route)
                    }
            }
            .tag(TabRoute.review)
            .tabItem {
                Label(TabRoute.review.titleHindi, systemImage: TabRoute.review.iconName)
            }

            // Profile Tab
            NavigationStack(path: $router.profilePath) {
                ProfilePlaceholderView()
                    .navigationDestination(for: Route.self) { route in
                        routeDestination(route)
                    }
            }
            .tag(TabRoute.profile)
            .tabItem {
                Label(TabRoute.profile.titleHindi, systemImage: TabRoute.profile.iconName)
            }
        }
        .tint(Theme.Colors.primary)
    }

    @ViewBuilder
    private func routeDestination(_ route: Route) -> some View {
        switch route {
        case .courseList:
            CourseListView()
        case .moduleList(let courseId):
            ModuleListView(courseId: courseId)
        case .lessonList(let courseId, let moduleId):
            LessonListView(courseId: courseId, moduleId: moduleId)
        case .lessonPlayer(let courseId, let moduleId, let lessonId):
            LessonPlayerPlaceholderView(courseId: courseId, moduleId: moduleId, lessonId: lessonId)
        case .lessonComplete(let lessonId, let score, let xp):
            LessonCompletePlaceholderView(lessonId: lessonId, score: score, xp: xp)
        case .reviewSession:
            ReviewPlaceholderView()
        case .vocabularyBrowser:
            Text("शब्दकोश (Vocabulary) — Coming Soon")
        case .vocabularyDetail:
            Text("शब्द विवरण (Word Detail) — Coming Soon")
        case .conversation:
            Text("बातचीत (Conversation) — Coming Soon")
        case .settings:
            Text("सेटिंग्स (Settings) — Coming Soon")
        case .onboarding:
            Text("स्वागत (Welcome) — Coming Soon")
        }
    }
}

// MARK: - Placeholder Views for Phase 2+

struct ReviewPlaceholderView: View {
    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Image(systemName: "arrow.clockwise.circle")
                .font(.system(size: 60))
                .foregroundStyle(Theme.Colors.primary.opacity(0.3))

            Text("दोहराएं")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Review — Coming in Phase 2")
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}

struct ProfilePlaceholderView: View {
    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Image(systemName: "person.circle")
                .font(.system(size: 60))
                .foregroundStyle(Theme.Colors.primary.opacity(0.3))

            Text("मेरा प्रोफ़ाइल")
                .font(.system(size: 24, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Profile — Coming in Phase 5")
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}

struct LessonPlayerPlaceholderView: View {
    let courseId: String
    let moduleId: String
    let lessonId: String

    @Environment(ContentService.self) private var contentService

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Image(systemName: "book.circle")
                .font(.system(size: 60))
                .foregroundStyle(Theme.Colors.primary)

            if let lesson = contentService.lesson(courseId: courseId, moduleId: moduleId, lessonId: lessonId) {
                Text(lesson.titleHi)
                    .font(.system(size: 24, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)

                Text(lesson.titleEn)
                    .font(.system(size: 17, weight: .regular, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)

                Text("\(lesson.activities.count) गतिविधियाँ")
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.Colors.primary)
            }

            Text("Lesson Player — Coming in Phase 2")
                .font(.system(size: 15, weight: .regular, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}

struct LessonCompletePlaceholderView: View {
    let lessonId: String
    let score: Int
    let xp: Int

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Text("🎉")
                .font(.system(size: 60))

            Text("बहुत अच्छा!")
                .font(.system(size: 28, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Score: \(score) • XP: +\(xp)")
                .font(.system(size: 17, weight: .medium, design: .rounded))
                .foregroundStyle(Theme.Colors.primary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}
