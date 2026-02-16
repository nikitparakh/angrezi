import Foundation

enum XPService {

    /// Calculate the total XP earned for a lesson, factoring in accuracy and streak bonuses.
    ///
    /// - Parameters:
    ///   - baseXP: The lesson's base XP reward.
    ///   - correctCount: Number of activities answered correctly.
    ///   - totalCount: Total number of activities in the lesson.
    ///   - currentStreak: The user's current daily practice streak.
    /// - Returns: The final XP amount after bonuses.
    static func calculateLessonXP(baseXP: Int, correctCount: Int, totalCount: Int, currentStreak: Int) -> Int {
        let accuracyBonus = Double(correctCount) / max(Double(totalCount), 1)
        let streakMultiplier: Double
        if currentStreak >= 7 {
            streakMultiplier = 1.5
        } else if currentStreak >= 3 {
            streakMultiplier = 1.2
        } else {
            streakMultiplier = 1.0
        }
        return Int(Double(baseXP) * accuracyBonus * streakMultiplier)
    }
}
