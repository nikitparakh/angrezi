import Foundation
import SwiftData

@Model
final class ModuleProgress {

    var id: UUID

    @Attribute(.unique)
    var moduleId: String

    var courseId: String
    var isUnlocked: Bool
    var startedAt: Date?
    var completedAt: Date?
    var completionPercentage: Double

    init(
        id: UUID = UUID(),
        moduleId: String,
        courseId: String,
        isUnlocked: Bool = false,
        startedAt: Date? = nil,
        completedAt: Date? = nil,
        completionPercentage: Double = 0.0
    ) {
        self.id = id
        self.moduleId = moduleId
        self.courseId = courseId
        self.isUnlocked = isUnlocked
        self.startedAt = startedAt
        self.completedAt = completedAt
        self.completionPercentage = completionPercentage
    }
}
