import Foundation

@Observable
final class LessonListViewModel {
    private let contentService: ContentService
    private let progressService: ProgressService

    let courseId: String
    let moduleId: String
    var moduleTitle: String = ""
    var lessons: [LessonItem] = []

    struct LessonItem: Identifiable {
        let id: String
        let lesson: Lesson
        let isCompleted: Bool
        let bestScore: Int
        let isAvailable: Bool
    }

    init(courseId: String, moduleId: String, contentService: ContentService, progressService: ProgressService) {
        self.courseId = courseId
        self.moduleId = moduleId
        self.contentService = contentService
        self.progressService = progressService
    }

    func loadLessons() {
        guard let module = contentService.module(courseId: courseId, moduleId: moduleId) else { return }
        moduleTitle = module.titleHi

        var previousCompleted = true
        lessons = module.lessons.map { lesson in
            let progress = progressService.lessonProgress(for: lesson.id, moduleId: moduleId, courseId: courseId)
            let isAvailable = previousCompleted
            previousCompleted = progress.isCompleted
            return LessonItem(
                id: lesson.id,
                lesson: lesson,
                isCompleted: progress.isCompleted,
                bestScore: progress.bestScore,
                isAvailable: isAvailable
            )
        }
    }
}
