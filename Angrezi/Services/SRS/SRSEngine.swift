import Foundation

// MARK: - SRSResult

struct SRSResult {
    let easeFactor: Double
    let intervalDays: Int
    let repetitions: Int
    let nextReviewDate: Date
}

// MARK: - SRSEngine (SM-2 Algorithm)

enum SRSEngine {

    /// Calculate the next review schedule using the SM-2 spaced repetition algorithm.
    ///
    /// - Parameters:
    ///   - quality: Rating from 0-5 (0 = complete blackout, 5 = perfect recall)
    ///   - easeFactor: Current ease factor (starts at 2.5)
    ///   - intervalDays: Current interval in days
    ///   - repetitions: Number of consecutive correct repetitions
    /// - Returns: Updated SRS parameters and the next review date.
    static func calculate(
        quality: Int,
        easeFactor: Double,
        intervalDays: Int,
        repetitions: Int
    ) -> SRSResult {
        let q = min(max(quality, 0), 5)

        var newEaseFactor = easeFactor
        var newInterval: Int
        var newRepetitions: Int

        if q >= 3 {
            // Successful recall — increase interval
            switch repetitions {
            case 0:
                newInterval = SRSConfig.firstIntervalDays
            case 1:
                newInterval = SRSConfig.secondIntervalDays
            default:
                newInterval = Int(round(Double(intervalDays) * easeFactor))
            }
            newRepetitions = repetitions + 1
        } else {
            // Failed recall — reset
            newInterval = SRSConfig.firstIntervalDays
            newRepetitions = 0
        }

        // Update ease factor: EF' = EF + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02))
        let qDiff = Double(5 - q)
        newEaseFactor = easeFactor + (0.1 - qDiff * (0.08 + qDiff * 0.02))
        newEaseFactor = max(newEaseFactor, SRSConfig.minimumEaseFactor)

        let nextReviewDate = Calendar.current.date(
            byAdding: .day,
            value: newInterval,
            to: Date()
        ) ?? Date().addingTimeInterval(TimeInterval(newInterval * 86400))

        return SRSResult(
            easeFactor: newEaseFactor,
            intervalDays: newInterval,
            repetitions: newRepetitions,
            nextReviewDate: nextReviewDate
        )
    }
}
