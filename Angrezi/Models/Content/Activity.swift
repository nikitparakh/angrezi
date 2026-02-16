import Foundation

// MARK: - ActivityType

enum ActivityType: String, Codable, Hashable, CaseIterable {
    case mcq
    case fillBlank = "fill_blank"
    case listenRepeat = "listen_repeat"
    case matchPairs = "match_pairs"
    case sentenceOrder = "sentence_order"
    case pictureMatch = "picture_match"
    case translateEH = "translate_eh"
    case translateHE = "translate_he"
    case listenChoose = "listen_choose"
    case dialogue
    case spelling
    case wordBuilder = "word_builder"
    case trueFalse = "true_false"
    case voiceCompare = "voice_compare"
}

// MARK: - ActivityFeedback

struct ActivityFeedback: Codable, Hashable {
    let correct: LocalizedText?
    let incorrect: LocalizedText?
}

// MARK: - Activity

struct Activity: Codable, Hashable, Identifiable {
    let id: String
    let type: ActivityType
    let order: Int?
    let instructionEn: String?
    let instructionHi: String?
    let content: ActivityContent
    let timeLimitSeconds: Int?
    let points: Int
    let hint: LocalizedText?
    let feedback: ActivityFeedback?

    enum CodingKeys: String, CodingKey {
        case id
        case type
        case order
        case instructionEn = "instruction_en"
        case instructionHi = "instruction_hi"
        case content
        case timeLimitSeconds = "time_limit_seconds"
        case points
        case hint
        case feedback
    }
}
