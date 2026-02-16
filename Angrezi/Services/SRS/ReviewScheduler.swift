import Foundation
import SwiftData

@Observable
final class ReviewScheduler {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    /// Fetch vocabulary items that are due for review, ordered by earliest due date.
    func dueItems(limit: Int = 50) -> [VocabularyProgress] {
        let now = Date()
        var descriptor = FetchDescriptor<VocabularyProgress>(
            predicate: #Predicate { item in
                item.nextReviewDate != nil && item.nextReviewDate! <= now
            },
            sortBy: [SortDescriptor(\.nextReviewDate)]
        )
        descriptor.fetchLimit = limit
        return (try? modelContext.fetch(descriptor)) ?? []
    }

    /// Record a review for a vocabulary item using SM-2 scoring.
    ///
    /// - Parameters:
    ///   - item: The vocabulary progress to update.
    ///   - quality: User's self-assessed quality rating (0-5).
    func reviewItem(_ item: VocabularyProgress, quality: Int) {
        let result = SRSEngine.calculate(
            quality: quality,
            easeFactor: item.easeFactor,
            intervalDays: item.intervalDays,
            repetitions: item.repetitions
        )
        item.easeFactor = result.easeFactor
        item.intervalDays = result.intervalDays
        item.repetitions = result.repetitions
        item.nextReviewDate = result.nextReviewDate
        item.lastReviewDate = Date()
        item.qualityHistory.append(quality)

        // Update status based on repetitions
        switch item.repetitions {
        case 0:
            item.status = .learning
        case 1...3:
            item.status = .learned
        default:
            item.status = .mastered
        }

        try? modelContext.save()
    }

    /// Count of new vocabulary items that were started (moved out of .new status) today.
    func newItemsToday() -> Int {
        let today = Calendar.current.startOfDay(for: Date())
        let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today)!

        let descriptor = FetchDescriptor<VocabularyProgress>(
            predicate: #Predicate { item in
                item.lastReviewDate != nil
                    && item.lastReviewDate! >= today
                    && item.lastReviewDate! < tomorrow
                    && item.repetitions <= 1
            }
        )
        let items = (try? modelContext.fetch(descriptor)) ?? []
        return items.filter { $0.status != .new }.count
    }
}
