import Foundation

// MARK: - ActivityContent

struct ActivityContent: Codable, Hashable {

    // MARK: MCQ

    let question: String?
    let questionAudio: String?
    let options: [MCQOption]?

    // MARK: Fill Blank

    let sentenceWithBlank: String?
    let answer: String?
    let wordBank: [String]?

    // MARK: Listen & Repeat

    let audioUrl: String?
    let displayText: String?
    let phonetic: String?
    let hindiEquivalent: String?
    let exampleWord: String?
    let exampleAudio: String?

    // MARK: Match Pairs

    let pairs: [MatchPair]?

    // MARK: Sentence Order

    let words: [String]?
    let correctOrder: [String]?
    let hindiTranslation: String?

    // MARK: Picture Match

    let items: [PictureItem]?

    // MARK: Translate

    let englishSentence: String?
    let hindiSentence: String?
    let hindiAnswer: String?
    let englishAnswer: String?

    // MARK: Dialogue

    let turns: [DialogueTurn]?
    let userRole: String?

    // MARK: Spelling / Word Builder

    let correctSpelling: String?
    let scrambledLetters: [String]?
    let correctWord: String?
    let hintImage: String?

    // MARK: True/False

    let statement: String?
    let isTrue: Bool?
    let explanation: LocalizedText?

    // MARK: Voice Compare

    let referenceAudio: String?
    let phonemesToCheck: [String]?

    // MARK: Audio (shared)

    let audio: String?

    enum CodingKeys: String, CodingKey {
        case question
        case questionAudio = "question_audio"
        case options
        case sentenceWithBlank = "sentence_with_blank"
        case answer
        case wordBank = "word_bank"
        case audioUrl = "audio_url"
        case displayText = "display_text"
        case phonetic
        case hindiEquivalent = "hindi_equivalent"
        case exampleWord = "example_word"
        case exampleAudio = "example_audio"
        case pairs
        case words
        case correctOrder = "correct_order"
        case hindiTranslation = "hindi_translation"
        case items
        case englishSentence = "english_sentence"
        case hindiSentence = "hindi_sentence"
        case hindiAnswer = "hindi_answer"
        case englishAnswer = "english_answer"
        case turns
        case userRole = "user_role"
        case correctSpelling = "correct_spelling"
        case scrambledLetters = "scrambled_letters"
        case correctWord = "correct_word"
        case hintImage = "hint_image"
        case statement
        case isTrue = "is_true"
        case explanation
        case referenceAudio = "reference_audio"
        case phonemesToCheck = "phonemes_to_check"
        case audio
    }
}

// MARK: - MCQOption

struct MCQOption: Codable, Hashable, Identifiable {
    let id: String
    let text: String
    let isCorrect: Bool

    enum CodingKeys: String, CodingKey {
        case id
        case text
        case isCorrect = "is_correct"
    }
}

// MARK: - MatchPair

struct MatchPair: Codable, Hashable {
    let left: String
    let right: String
    let audio: String?
}

// MARK: - PictureItem

struct PictureItem: Codable, Hashable {
    let word: String
    let image: String
    let audio: String?
}

// MARK: - DialogueTurn

struct DialogueTurn: Codable, Hashable {
    let turnNumber: Int
    let characterId: String
    let textEn: String
    let textHi: String
    let transliteration: String?
    let audio: String?
    let vocabularyHighlights: [String]?

    enum CodingKeys: String, CodingKey {
        case turnNumber = "turn_number"
        case characterId = "character_id"
        case textEn = "text_en"
        case textHi = "text_hi"
        case transliteration
        case audio
        case vocabularyHighlights = "vocabulary_highlights"
    }
}
