import Foundation
import SwiftData

@Model
final class LessonProgress {

    var id: UUID

    @Attribute(.unique)
    var lessonId: String

    var moduleId: String
    var courseId: String
    var isCompleted: Bool
    var bestScore: Int
    var attempts: Int
    var lastAttemptAt: Date?
    var xpEarned: Int

    init(
        id: UUID = UUID(),
        lessonId: String,
        moduleId: String,
        courseId: String,
        isCompleted: Bool = false,
        bestScore: Int = 0,
        attempts: Int = 0,
        lastAttemptAt: Date? = nil,
        xpEarned: Int = 0
    ) {
        self.id = id
        self.lessonId = lessonId
        self.moduleId = moduleId
        self.courseId = courseId
        self.isCompleted = isCompleted
        self.bestScore = bestScore
        self.attempts = attempts
        self.lastAttemptAt = lastAttemptAt
        self.xpEarned = xpEarned
    }
}
