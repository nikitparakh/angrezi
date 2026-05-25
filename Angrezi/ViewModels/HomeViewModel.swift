import Foundation
import SwiftData

@Observable
final class HomeViewModel {
    private let progressService: ProgressService
    private let streakService: StreakService
    private let contentService: ContentService

    var currentStreak: Int = 0
    var hasPracticedToday: Bool = false
    var totalXP: Int = 0
    var wordsLearned: Int = 0
    var lessonsCompleted: Int = 0
    var dailyGoalMinutes: Int = 15
    var todayMinutes: Int = 0
    var continueLessonTitle: String?
    var continueLessonId: String?
    var continueModuleId: String?
    var continueCourseId: String?

    var dailyGoalProgress: Double {
        guard dailyGoalMinutes > 0 else { return 0 }
        return min(Double(todayMinutes) / Double(dailyGoalMinutes), 1.0)
    }

    init(progressService: ProgressService, streakService: StreakService, contentService: ContentService) {
        self.progressService = progressService
        self.streakService = streakService
        self.contentService = contentService
    }

    func loadData() {
        let profile = progressService.getOrCreateProfile()
        totalXP = profile.totalXP
        wordsLearned = profile.wordsLearned
        lessonsCompleted = profile.lessonsCompleted
        dailyGoalMinutes = profile.dailyGoalMinutes

        currentStreak = streakService.currentStreak()
        hasPracticedToday = streakService.hasPracticedToday()
        todayMinutes = streakService.todayMinutesPracticed()

        // Find continue lesson
        if let courseId = profile.currentCourseId,
           let course = contentService.course(byId: courseId) {
            continueCourseId = courseId
            // Find first incomplete lesson
            for module in course.modules {
                for lesson in module.lessons {
                    let progress = progressService.lessonProgress(for: lesson.id, moduleId: module.id, courseId: courseId)
                    if !progress.isCompleted {
                        continueLessonTitle = lesson.titleHi
                        continueLessonId = lesson.id
                        continueModuleId = module.id
                        return
                    }
                }
            }
        } else {
            // Default to first course, first lesson
            if let course = contentService.courses.first,
               let module = course.modules.first,
               let lesson = module.lessons.first {
                continueCourseId = course.id
                continueModuleId = module.id
                continueLessonId = lesson.id
                continueLessonTitle = lesson.titleHi
            }
        }
    }
}
