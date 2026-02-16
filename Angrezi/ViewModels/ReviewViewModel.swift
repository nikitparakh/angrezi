import Foundation
import SwiftData

@Observable
final class ReviewViewModel {
    private let scheduler: ReviewScheduler
    private let contentService: ContentService

    private(set) var dueItems: [VocabularyProgress] = []
    private(set) var currentIndex: Int = 0
    private(set) var isShowingAnswer: Bool = false
    private(set) var sessionReviewedCount: Int = 0
    private(set) var isSessionComplete: Bool = false

    var currentItem: VocabularyProgress? {
        guard currentIndex < dueItems.count else { return nil }
        return dueItems[currentIndex]
    }

    /// Look up the vocabulary entry for the current review item to display English/Hindi text.
    var currentVocabularyEntry: VocabularyEntry? {
        guard let item = currentItem else { return nil }
        return contentService.vocabularyEntry(byId: item.vocabularyId)
    }

    /// The front of the flashcard (English word).
    var frontText: String {
        currentVocabularyEntry?.englishWord ?? ""
    }

    /// The back of the flashcard (Hindi translation + transliteration).
    var backText: String {
        guard let entry = currentVocabularyEntry else { return "" }
        return "\(entry.hindiTranslation)\n(\(entry.hindiTransliteration))"
    }

    var remainingCount: Int {
        max(dueItems.count - currentIndex, 0)
    }

    var totalDueCount: Int { dueItems.count }

    init(scheduler: ReviewScheduler, contentService: ContentService) {
        self.scheduler = scheduler
        self.contentService = contentService
    }

    // MARK: - Load

    func loadDueItems() {
        dueItems = scheduler.dueItems(limit: SRSConfig.maxReviewItemsPerDay)
        currentIndex = 0
        sessionReviewedCount = 0
        isSessionComplete = dueItems.isEmpty
        isShowingAnswer = false
    }

    // MARK: - Card Interaction

    func showAnswer() {
        isShowingAnswer = true
    }

    /// Rate the current item with a quality score (0-5) and advance to the next card.
    func rateItem(quality: Int) {
        guard let item = currentItem else { return }

        scheduler.reviewItem(item, quality: quality)
        sessionReviewedCount += 1
        isShowingAnswer = false

        if currentIndex < dueItems.count - 1 {
            currentIndex += 1
        } else {
            isSessionComplete = true
        }
    }

    // MARK: - Session

    func resetSession() {
        loadDueItems()
    }
}
