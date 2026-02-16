import Foundation
import SwiftData

@Model
final class CourseProgress {

    var id: UUID

    @Attribute(.unique)
    var courseId: String

    var isUnlocked: Bool
    var startedAt: Date?
    var completedAt: Date?
    var completionPercentage: Double
    var totalScore: Int

    init(
        id: UUID = UUID(),
        courseId: String,
        isUnlocked: Bool = false,
        startedAt: Date? = nil,
        completedAt: Date? = nil,
        completionPercentage: Double = 0.0,
        totalScore: Int = 0
    ) {
        self.id = id
        self.courseId = courseId
        self.isUnlocked = isUnlocked
        self.startedAt = startedAt
        self.completedAt = completedAt
        self.completionPercentage = completionPercentage
        self.totalScore = totalScore
    }
}
