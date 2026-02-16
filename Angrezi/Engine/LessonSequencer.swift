import Foundation

@Observable
final class LessonSequencer {
    let lesson: Lesson
    private(set) var currentIndex: Int = 0
    private(set) var scores: [ActivityScore] = []
    private(set) var isComplete: Bool = false

    var currentActivity: Activity? {
        guard currentIndex < lesson.activities.count else { return nil }
        return lesson.activities[currentIndex]
    }

    var progress: Double {
        guard !lesson.activities.isEmpty else { return 0 }
        return Double(currentIndex) / Double(lesson.activities.count)
    }

    var totalScore: Int { scores.reduce(0) { $0 + $1.pointsEarned } }
    var maxPossibleScore: Int { scores.reduce(0) { $0 + $1.maxPoints } }
    var correctCount: Int { scores.filter(\.isCorrect).count }

    init(lesson: Lesson) {
        self.lesson = lesson
    }

    func submitAnswer(_ score: ActivityScore) {
        scores.append(score)
        if currentIndex < lesson.activities.count - 1 {
            currentIndex += 1
        } else {
            isComplete = true
        }
    }

    func reset() {
        currentIndex = 0
        scores = []
        isComplete = false
    }
}
