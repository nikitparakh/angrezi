import SwiftUI
import SwiftData

@main
struct AngreziApp: App {
    @State private var contentService = ContentService()
    @State private var router = AppRouter()
    @State private var audioService = AudioService()

    var body: some Scene {
        WindowGroup {
            ServiceBootstrapView()
                .environment(contentService)
                .environment(router)
                .environment(audioService)
                .onAppear {
                    contentService.loadAllContent()
                }
        }
        .modelContainer(for: [
            UserProfile.self,
            CourseProgress.self,
            ModuleProgress.self,
            LessonProgress.self,
            ActivityResult.self,
            VocabularyProgress.self,
            DailyStreak.self,
            Achievement.self
        ])
    }
}

/// Reads ModelContext from environment and creates services that depend on it.
struct ServiceBootstrapView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var progressService: ProgressService?
    @State private var streakService: StreakService?

    var body: some View {
        Group {
            if let progressService, let streakService {
                SplashView()
                    .environment(progressService)
                    .environment(streakService)
            } else {
                Color.clear
            }
        }
        .onAppear {
            if progressService == nil {
                progressService = ProgressService(modelContext: modelContext)
            }
            if streakService == nil {
                streakService = StreakService(modelContext: modelContext)
            }
        }
    }
}
