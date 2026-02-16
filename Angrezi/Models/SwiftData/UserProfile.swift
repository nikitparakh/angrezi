import Foundation
import SwiftData

// MARK: - Script Preference

enum ScriptPreference: String, Codable, CaseIterable {
    case roman
    case devanagari
}

// MARK: - Font Size

enum FontSize: String, Codable, CaseIterable {
    case standard
    case large
    case extraLarge
}

// MARK: - UserProfile

@Model
final class UserProfile {

    // MARK: Identity

    var id: UUID
    var createdAt: Date
    var lastActiveAt: Date

    // MARK: Preferences

    var displayName: String
    var preferredScript: ScriptPreference
    var fontSize: FontSize
    var audioSpeed: Double
    var dailyGoalMinutes: Int
    var onboardingCompleted: Bool

    // MARK: Lifetime Stats

    var totalXP: Int
    var wordsLearned: Int
    var lessonsCompleted: Int
    var totalMinutes: Int

    // MARK: Current Position

    var currentCourseId: String?
    var currentLessonId: String?

    // MARK: Init

    init(
        id: UUID = UUID(),
        createdAt: Date = .now,
        lastActiveAt: Date = .now,
        displayName: String = "",
        preferredScript: ScriptPreference = .roman,
        fontSize: FontSize = .large,
        audioSpeed: Double = 1.0,
        dailyGoalMinutes: Int = 15,
        onboardingCompleted: Bool = false,
        totalXP: Int = 0,
        wordsLearned: Int = 0,
        lessonsCompleted: Int = 0,
        totalMinutes: Int = 0,
        currentCourseId: String? = nil,
        currentLessonId: String? = nil
    ) {
        self.id = id
        self.createdAt = createdAt
        self.lastActiveAt = lastActiveAt
        self.displayName = displayName
        self.preferredScript = preferredScript
        self.fontSize = fontSize
        self.audioSpeed = audioSpeed
        self.dailyGoalMinutes = dailyGoalMinutes
        self.onboardingCompleted = onboardingCompleted
        self.totalXP = totalXP
        self.wordsLearned = wordsLearned
        self.lessonsCompleted = lessonsCompleted
        self.totalMinutes = totalMinutes
        self.currentCourseId = currentCourseId
        self.currentLessonId = currentLessonId
    }
}
