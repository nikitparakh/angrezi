import Foundation
import SwiftData

@Observable
final class LessonPlayerViewModel {
    private let courseId: String
    private let moduleId: String
    private let lessonId: String
    private let contentService: ContentService
    private let progressService: ProgressService
    private let streakService: StreakService

    private(set) var sequencer: LessonSequencer?
    private(set) var xpEarned: Int = 0
    private(set) var isLoading: Bool = true
    private(set) var error: String?

    var currentActivity: Activity? { sequencer?.currentActivity }
    var progress: Double { sequencer?.progress ?? 0 }
    var isComplete: Bool { sequencer?.isComplete ?? false }
    var totalScore: Int { sequencer?.totalScore ?? 0 }
    var correctCount: Int { sequencer?.correctCount ?? 0 }
    var totalActivities: Int { sequencer?.lesson.activities.count ?? 0 }

    init(
        courseId: String,
        moduleId: String,
        lessonId: String,
        contentService: ContentService,
        progressService: ProgressService,
        streakService: StreakService
    ) {
        self.courseId = courseId
        self.moduleId = moduleId
        self.lessonId = lessonId
        self.contentService = contentService
        self.progressService = progressService
        self.streakService = streakService
    }

    // MARK: - Load

    func loadLesson() {
        isLoading = true
        error = nil

        guard let lesson = contentService.lesson(courseId: courseId, moduleId: moduleId, lessonId: lessonId) else {
            error = "पाठ लोड नहीं हो सका"
            isLoading = false
            return
        }

        sequencer = LessonSequencer(lesson: lesson)
        isLoading = false
    }

    // MARK: - Activity Completion

    func handleActivityComplete(_ score: ActivityScore) {
        guard let sequencer else { return }

        // Save the individual activity result
        if let activity = sequencer.currentActivity {
            progressService.saveActivityResult(
                activityId: activity.id,
                lessonId: lessonId,
                isCorrect: score.isCorrect,
                score: score.pointsEarned,
                timeSpent: 0,
                userAnswer: "",
                attempt: 1
            )
        }

        // Advance the sequencer
        sequencer.submitAnswer(score)

        // If the lesson is now complete, finalize
        if sequencer.isComplete {
            finishLesson()
        }
    }

    // MARK: - Retry

    func retryLesson() {
        sequencer?.reset()
        xpEarned = 0
    }

    // MARK: - Private

    private func finishLesson() {
        guard let sequencer else { return }

        let currentStreak = streakService.currentStreak()
        let baseXP = sequencer.lesson.xpReward

        xpEarned = XPService.calculateLessonXP(
            baseXP: baseXP,
            correctCount: sequencer.correctCount,
            totalCount: sequencer.lesson.activities.count,
            currentStreak: currentStreak
        )

        // Save lesson completion progress
        progressService.completeLesson(
            lessonId: lessonId,
            moduleId: moduleId,
            courseId: courseId,
            score: sequencer.totalScore,
            xp: xpEarned
        )

        // Record practice in the streak
        streakService.recordPractice(
            minutes: sequencer.lesson.estimatedMinutes,
            lessons: 1,
            xp: xpEarned
        )
    }
}
