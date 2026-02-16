import Foundation

// MARK: - DialogueCharacter

struct DialogueCharacter: Codable, Hashable, Identifiable {
    let id: String
    let name: String
    let role: String
    let gender: String
}

// MARK: - KeyPhrase

struct KeyPhrase: Codable, Hashable {
    let en: String
    let hi: String
}

// MARK: - Dialogue

struct Dialogue: Codable, Hashable, Identifiable {
    let id: String
    let titleEn: String
    let titleHi: String
    let cefrLevel: String
    let scenario: String
    let settingDescription: LocalizedText
    let characters: [DialogueCharacter]
    let turns: [DialogueTurn]
    let keyPhrases: [KeyPhrase]
    let culturalContext: LocalizedText?

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case cefrLevel = "cefr_level"
        case scenario
        case settingDescription = "setting_description"
        case characters
        case turns
        case keyPhrases = "key_phrases"
        case culturalContext = "cultural_context"
    }
}
