import Foundation
import SwiftData

@Model
final class DailyStreak {

    var id: UUID

    /// Calendar date for this streak entry (unique per day).
    @Attribute(.unique)
    var date: Date

    var minutesPracticed: Int
    var lessonsCompleted: Int
    var xpEarned: Int

    init(
        id: UUID = UUID(),
        date: Date = .now,
        minutesPracticed: Int = 0,
        lessonsCompleted: Int = 0,
        xpEarned: Int = 0
    ) {
        self.id = id
        self.date = date
        self.minutesPracticed = minutesPracticed
        self.lessonsCompleted = lessonsCompleted
        self.xpEarned = xpEarned
    }
}
