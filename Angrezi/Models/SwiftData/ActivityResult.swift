import Foundation
import SwiftData

@Model
final class ActivityResult {

    var id: UUID
    var activityId: String
    var lessonId: String
    var isCorrect: Bool
    var score: Int
    var timeSpentSeconds: Double
    var userAnswer: String
    var attemptNumber: Int
    var completedAt: Date

    init(
        id: UUID = UUID(),
        activityId: String,
        lessonId: String,
        isCorrect: Bool,
        score: Int = 0,
        timeSpentSeconds: Double = 0.0,
        userAnswer: String = "",
        attemptNumber: Int = 1,
        completedAt: Date = .now
    ) {
        self.id = id
        self.activityId = activityId
        self.lessonId = lessonId
        self.isCorrect = isCorrect
        self.score = score
        self.timeSpentSeconds = timeSpentSeconds
        self.userAnswer = userAnswer
        self.attemptNumber = attemptNumber
        self.completedAt = completedAt
    }
}
