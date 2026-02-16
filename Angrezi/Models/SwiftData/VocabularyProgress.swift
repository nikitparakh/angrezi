import Foundation
import SwiftData

// MARK: - Vocabulary Status

enum VocabularyStatus: String, Codable, CaseIterable {
    case new
    case learning
    case learned
    case mastered
}

// MARK: - VocabularyProgress

@Model
final class VocabularyProgress {

    var id: UUID

    @Attribute(.unique)
    var vocabularyId: String

    var status: VocabularyStatus

    // MARK: SM-2 Spaced Repetition Fields

    /// Ease factor controls how quickly the interval grows. Starts at 2.5.
    var easeFactor: Double

    /// Number of days until the next review.
    var intervalDays: Int

    /// Number of consecutive correct repetitions.
    var repetitions: Int

    /// The date when this word should next be reviewed.
    var nextReviewDate: Date?

    /// The date of the most recent review.
    var lastReviewDate: Date?

    /// History of quality ratings (0-5) from each review session.
    var qualityHistory: [Int]

    init(
        id: UUID = UUID(),
        vocabularyId: String,
        status: VocabularyStatus = .new,
        easeFactor: Double = 2.5,
        intervalDays: Int = 0,
        repetitions: Int = 0,
        nextReviewDate: Date? = nil,
        lastReviewDate: Date? = nil,
        qualityHistory: [Int] = []
    ) {
        self.id = id
        self.vocabularyId = vocabularyId
        self.status = status
        self.easeFactor = easeFactor
        self.intervalDays = intervalDays
        self.repetitions = repetitions
        self.nextReviewDate = nextReviewDate
        self.lastReviewDate = lastReviewDate
        self.qualityHistory = qualityHistory
    }
}
