import Foundation

@Observable
final class ModuleListViewModel {
    private let contentService: ContentService
    private let progressService: ProgressService

    let courseId: String
    var courseTitle: String = ""
    var modules: [ModuleItem] = []

    struct ModuleItem: Identifiable {
        let id: String
        let module: Module
        let isUnlocked: Bool
        let completionPercentage: Double
    }

    init(courseId: String, contentService: ContentService, progressService: ProgressService) {
        self.courseId = courseId
        self.contentService = contentService
        self.progressService = progressService
    }

    func loadModules() {
        guard let course = contentService.course(byId: courseId) else { return }
        courseTitle = course.titleHi

        modules = course.modules.enumerated().map { index, module in
            let progress = progressService.moduleProgress(for: module.id, courseId: courseId)
            return ModuleItem(
                id: module.id,
                module: module,
                isUnlocked: index == 0 || progress.isUnlocked,
                completionPercentage: progress.completionPercentage
            )
        }
    }
}
