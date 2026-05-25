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
                ProfileView()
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
            VocabularyBrowserView()
        case .vocabularyDetail(let vocabularyId):
            VocabularyDetailView(vocabularyId: vocabularyId)
        case .conversation:
            ConversationView()
        case .settings:
            SettingsView()
        case .profile:
            ProfileView()
        case .onboarding:
            OnboardingContainerView(onComplete: {
                router.popToRoot(tab: router.selectedTab)
            })
        }
    }
}
