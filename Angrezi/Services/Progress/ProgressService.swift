import Foundation
import SwiftData

@Observable
final class ProgressService {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - User Profile

    func getOrCreateProfile() -> UserProfile {
        let descriptor = FetchDescriptor<UserProfile>()
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let profile = UserProfile()
        modelContext.insert(profile)
        try? modelContext.save()
        return profile
    }

    // MARK: - Course Progress

    func courseProgress(for courseId: String) -> CourseProgress {
        let descriptor = FetchDescriptor<CourseProgress>(
            predicate: #Predicate { $0.courseId == courseId }
        )
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let progress = CourseProgress(courseId: courseId, isUnlocked: courseId == "course_a1_01")
        modelContext.insert(progress)
        try? modelContext.save()
        return progress
    }

    // MARK: - Module Progress

    func moduleProgress(for moduleId: String, courseId: String) -> ModuleProgress {
        let descriptor = FetchDescriptor<ModuleProgress>(
            predicate: #Predicate { $0.moduleId == moduleId }
        )
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let progress = ModuleProgress(moduleId: moduleId, courseId: courseId, isUnlocked: moduleId.hasSuffix("_01"))
        modelContext.insert(progress)
        try? modelContext.save()
        return progress
    }

    // MARK: - Lesson Progress

    func lessonProgress(for lessonId: String, moduleId: String, courseId: String) -> LessonProgress {
        let descriptor = FetchDescriptor<LessonProgress>(
            predicate: #Predicate { $0.lessonId == lessonId }
        )
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let progress = LessonProgress(lessonId: lessonId, moduleId: moduleId, courseId: courseId)
        modelContext.insert(progress)
        try? modelContext.save()
        return progress
    }

    func completeLesson(lessonId: String, moduleId: String, courseId: String, score: Int, xp: Int) {
        let progress = lessonProgress(for: lessonId, moduleId: moduleId, courseId: courseId)
        progress.isCompleted = true
        progress.attempts += 1
        progress.lastAttemptAt = Date()
        progress.xpEarned = max(progress.xpEarned, xp)
        if score > progress.bestScore {
            progress.bestScore = score
        }

        // Update profile
        let profile = getOrCreateProfile()
        profile.totalXP += xp
        profile.lessonsCompleted += 1
        profile.lastActiveAt = Date()

        // Update module progress
        updateModuleCompletion(moduleId: moduleId, courseId: courseId)

        try? modelContext.save()
    }

    // MARK: - Activity Results

    func saveActivityResult(activityId: String, lessonId: String, isCorrect: Bool, score: Int, timeSpent: Double, userAnswer: String, attempt: Int) {
        let result = ActivityResult(
            activityId: activityId,
            lessonId: lessonId,
            isCorrect: isCorrect,
            score: score,
            timeSpentSeconds: timeSpent,
            userAnswer: userAnswer,
            attemptNumber: attempt
        )
        modelContext.insert(result)
        try? modelContext.save()
    }

    // MARK: - Vocabulary Progress

    func vocabularyProgress(for vocabularyId: String) -> VocabularyProgress {
        let descriptor = FetchDescriptor<VocabularyProgress>(
            predicate: #Predicate { $0.vocabularyId == vocabularyId }
        )
        if let existing = try? modelContext.fetch(descriptor).first {
            return existing
        }
        let progress = VocabularyProgress(vocabularyId: vocabularyId)
        modelContext.insert(progress)
        try? modelContext.save()
        return progress
    }

    func dueVocabularyItems() -> [VocabularyProgress] {
        let now = Date()
        let descriptor = FetchDescriptor<VocabularyProgress>(
            predicate: #Predicate { item in
                item.nextReviewDate != nil && item.nextReviewDate! <= now
            },
            sortBy: [SortDescriptor(\.nextReviewDate)]
        )
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    // MARK: - Private

    private func updateModuleCompletion(moduleId: String, courseId: String) {
        let descriptor = FetchDescriptor<LessonProgress>(
            predicate: #Predicate { $0.moduleId == moduleId }
        )
        guard let lessons = try? modelContext.fetch(descriptor) else { return }
        let completed = lessons.filter(\.isCompleted).count
        let total = max(lessons.count, 1)

        let module = moduleProgress(for: moduleId, courseId: courseId)
        module.completionPercentage = Double(completed) / Double(total)
        if module.completionPercentage >= 1.0 {
            module.completedAt = Date()
        }
    }
}
