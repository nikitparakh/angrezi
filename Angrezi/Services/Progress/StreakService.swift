import Foundation
import SwiftData

@Observable
final class StreakService {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    /// Record practice for today. Creates or updates DailyStreak.
    func recordPractice(minutes: Int = 0, lessons: Int = 0, xp: Int = 0) {
        let today = Calendar.current.startOfDay(for: Date())
        guard let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today) else { return }

        let descriptor = FetchDescriptor<DailyStreak>(
            predicate: #Predicate { streak in
                streak.date >= today && streak.date < tomorrow
            }
        )

        if let existing = try? modelContext.fetch(descriptor).first {
            existing.minutesPracticed += minutes
            existing.lessonsCompleted += lessons
            existing.xpEarned += xp
        } else {
            let streak = DailyStreak(
                date: today,
                minutesPracticed: minutes,
                lessonsCompleted: lessons,
                xpEarned: xp
            )
            modelContext.insert(streak)
        }

        try? modelContext.save()
    }

    /// Calculate current streak (consecutive days with practice). Never resets — just pauses.
    func currentStreak() -> Int {
        let descriptor = FetchDescriptor<DailyStreak>(
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        guard let streaks = try? modelContext.fetch(descriptor), !streaks.isEmpty else {
            return 0
        }

        var count = 0
        var expectedDate = Calendar.current.startOfDay(for: Date())

        for streak in streaks {
            let streakDate = Calendar.current.startOfDay(for: streak.date)

            if streakDate == expectedDate {
                count += 1
                guard let prev = Calendar.current.date(byAdding: .day, value: -1, to: expectedDate) else { break }
                expectedDate = prev
            } else if streakDate < expectedDate {
                // Gap found — streak pauses here (doesn't reset to 0, just stops counting)
                break
            }
        }

        return count
    }

    /// Total days ever practiced
    func totalDaysPracticed() -> Int {
        let descriptor = FetchDescriptor<DailyStreak>()
        return (try? modelContext.fetchCount(descriptor)) ?? 0
    }

    /// Minutes practiced today
    func todayMinutesPracticed() -> Int {
        let today = Calendar.current.startOfDay(for: Date())
        guard let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today) else { return 0 }

        let descriptor = FetchDescriptor<DailyStreak>(
            predicate: #Predicate { streak in
                streak.date >= today && streak.date < tomorrow
            }
        )
        return (try? modelContext.fetch(descriptor).first?.minutesPracticed) ?? 0
    }

    /// Whether the user has practiced today
    func hasPracticedToday() -> Bool {
        let today = Calendar.current.startOfDay(for: Date())
        guard let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: today) else { return false }

        let descriptor = FetchDescriptor<DailyStreak>(
            predicate: #Predicate { streak in
                streak.date >= today && streak.date < tomorrow
            }
        )
        return ((try? modelContext.fetchCount(descriptor)) ?? 0) > 0
    }
}
