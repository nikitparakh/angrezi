import Foundation

enum AppConfig {
    // API Keys: loaded from the Xcode scheme's environment variables or a
    // bundled Secrets.plist (gitignored). See README for setup. When unset,
    // features that depend on them gracefully degrade (see `.isEmpty` checks).
    static let geminiAPIKey = SecretsLoader.value(for: "GEMINI_API_KEY")
    static let deepgramAPIKey = SecretsLoader.value(for: "DEEPGRAM_API_KEY")

    // Feature Flags
    static let isVoiceEnabled = true
    static let isAIEnabled = true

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

/// Loads secret values without baking them into source. Lookup order:
/// 1. Process environment (set via Xcode scheme → Run → Environment Variables).
/// 2. `Secrets.plist` bundled with the app (gitignored; copy from `Secrets.example.plist`).
/// 3. Empty string. Callers must check `.isEmpty` and degrade gracefully.
enum SecretsLoader {
    static func value(for key: String) -> String {
        if let env = ProcessInfo.processInfo.environment[key], !env.isEmpty {
            return env
        }
        if let value = bundledSecrets[key], !value.isEmpty {
            return value
        }
        return ""
    }

    private static let bundledSecrets: [String: String] = {
        guard
            let url = Bundle.main.url(forResource: "Secrets", withExtension: "plist"),
            let data = try? Data(contentsOf: url),
            let plist = try? PropertyListSerialization.propertyList(from: data, options: [], format: nil),
            let dict = plist as? [String: String]
        else {
            return [:]
        }
        return dict
    }()
}

