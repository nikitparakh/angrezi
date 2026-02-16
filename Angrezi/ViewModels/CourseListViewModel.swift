import Foundation

@Observable
final class CourseListViewModel {
    private let contentService: ContentService
    private let progressService: ProgressService

    var courses: [CourseItem] = []

    struct CourseItem: Identifiable {
        let id: String
        let course: Course
        let isUnlocked: Bool
        let completionPercentage: Double
    }

    init(contentService: ContentService, progressService: ProgressService) {
        self.contentService = contentService
        self.progressService = progressService
    }

    func loadCourses() {
        courses = contentService.courses.map { course in
            let progress = progressService.courseProgress(for: course.id)
            return CourseItem(
                id: course.id,
                course: course,
                isUnlocked: progress.isUnlocked,
                completionPercentage: progress.completionPercentage
            )
        }
    }
}
