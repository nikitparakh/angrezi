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
                ReviewSessionView()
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
            LessonPlayerView(courseId: courseId, moduleId: moduleId, lessonId: lessonId)
        case .lessonComplete:
            // Lesson complete is now handled inside LessonPlayerView
            EmptyView()
        case .reviewSession:
            ReviewSessionView()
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

// MARK: - Placeholder Views for Phase 5+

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
