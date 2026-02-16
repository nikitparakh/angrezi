import Foundation

enum AppConfig {
    // API Keys (move to .env or Keychain for production)
    static let geminiAPIKey = ""
    static let deepgramAPIKey = ""

    // Feature Flags
    static let isVoiceEnabled = false  // Phase 3
    static let isAIEnabled = false     // Phase 4

    // Content
    static let maxNewVocabPerDay = 10
    static let maxReviewsPerDay = 50
    static let defaultLessonMinutes = 10

    // Audio
    static let defaultAudioSpeed: Float = 1.0
    static let slowAudioSpeed: Float = 0.75
    static let slowerAudioSpeed: Float = 0.5

    // SRS
    static let initialEaseFactor: Double = 2.5
    static let minimumEaseFactor: Double = 1.3
    static let firstIntervalDays = 1
    static let secondIntervalDays = 3

    // XP
    static let xpPerCorrectAnswer = 5
    static let xpLessonComplete = 10
    static let streakBonusMultiplier = 1.5
}
