import Foundation

enum SRSConfig {
    /// Maximum number of new vocabulary items introduced per day.
    static let maxNewItemsPerDay = 10

    /// Maximum number of review items shown per day.
    static let maxReviewItemsPerDay = 50

    /// Starting ease factor for new vocabulary items (SM-2 default).
    static let initialEaseFactor = 2.5

    /// Minimum ease factor — items never become "easier" than this.
    static let minimumEaseFactor = 1.3

    /// Interval after the first successful review.
    static let firstIntervalDays = 1

    /// Interval after the second successful review.
    static let secondIntervalDays = 3

    /// Hindi labels for each quality rating level (0-5).
    static let qualityLabels: [Int: String] = [
        0: "बिल्कुल याद नहीं",
        1: "गलत",
        2: "कठिन",
        3: "मुश्किल लेकिन सही",
        4: "अच्छा",
        5: "आसान"
    ]
}
