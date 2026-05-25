import Foundation

// MARK: - FlexibleAnswer (handles correct_answer being String or Bool in JSON)

enum FlexibleAnswer: Codable, Hashable {
    case string(String)
    case bool(Bool)

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let boolValue = try? container.decode(Bool.self) {
            self = .bool(boolValue)
        } else if let stringValue = try? container.decode(String.self) {
            self = .string(stringValue)
        } else {
            throw DecodingError.typeMismatch(
                FlexibleAnswer.self,
                DecodingError.Context(codingPath: decoder.codingPath, debugDescription: "Expected String or Bool")
            )
        }
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch self {
        case .string(let value): try container.encode(value)
        case .bool(let value): try container.encode(value)
        }
    }

    var stringValue: String? {
        if case .string(let s) = self { return s }
        return nil
    }

    var boolValue: Bool? {
        if case .bool(let b) = self { return b }
        return nil
    }
}

// MARK: - ActivityContent

struct ActivityContent: Codable, Hashable {

    // MARK: Listen & Repeat

    let audioText: String?
    let displayTextEn: String?
    let displayTextHi: String?
    let transliteration: String?
    let phoneticHint: String?

    // MARK: MCQ

    let questionEn: String?
    let questionHi: String?
    let options: [MCQOption]?
    let correctOptionId: String?

    // MARK: Match Pairs

    let pairs: [MatchPair]?

    // MARK: Fill Blank

    let sentenceTemplateEn: String?
    let sentenceTemplateHi: String?
    let correctAnswer: FlexibleAnswer?
    let acceptableAnswers: [String]?
    let hintEn: String?
    let hintHi: String?

    // MARK: Sentence Order

    let jumbledWords: [String]?
    let correctOrder: [String]?
    let correctSentenceEn: String?
    let correctSentenceHi: String?

    // MARK: Translate E→H

    let sourceTextEn: String?
    let acceptableAnswersHi: [String]?

    // MARK: Translate H→E

    let sourceTextHi: String?
    let acceptableAnswersEn: [String]?

    // MARK: True/False

    let statementEn: String?
    let statementHi: String?
    let explanationEn: String?
    let explanationHi: String?

    // MARK: Dialogue

    let turns: [DialogueTurn]?
    let userRole: String?

    // MARK: Spelling / Word Builder

    let correctSpelling: String?
    let scrambledLetters: [String]?
    let correctWord: String?
    let hintImage: String?

    // MARK: Voice Compare

    let referenceAudio: String?
    let phonemesToCheck: [String]?

    // MARK: Picture Match

    let items: [PictureItem]?
    let correctItemIndices: [Int]?

    // MARK: Audio (shared)

    let audio: String?
    let audioUrl: String?

    // MARK: Convenience

    var correctAnswerString: String? { correctAnswer?.stringValue }
    var correctAnswerBool: Bool? { correctAnswer?.boolValue }

    enum CodingKeys: String, CodingKey {
        case audioText = "audio_text"
        case displayTextEn = "display_text_en"
        case displayTextHi = "display_text_hi"
        case transliteration
        case phoneticHint = "phonetic_hint"
        case questionEn = "question_en"
        case questionHi = "question_hi"
        case options
        case correctOptionId = "correct_option_id"
        case pairs
        case sentenceTemplateEn = "sentence_template_en"
        case sentenceTemplateHi = "sentence_template_hi"
        case correctAnswer = "correct_answer"
        case acceptableAnswers = "acceptable_answers"
        case hintEn = "hint_en"
        case hintHi = "hint_hi"
        case jumbledWords = "jumbled_words"
        case correctOrder = "correct_order"
        case correctSentenceEn = "correct_sentence_en"
        case correctSentenceHi = "correct_sentence_hi"
        case sourceTextEn = "source_text_en"
        case acceptableAnswersHi = "acceptable_answers_hi"
        case sourceTextHi = "source_text_hi"
        case acceptableAnswersEn = "acceptable_answers_en"
        case statementEn = "statement_en"
        case statementHi = "statement_hi"
        case explanationEn = "explanation_en"
        case explanationHi = "explanation_hi"
        case turns
        case userRole = "user_role"
        case correctSpelling = "correct_spelling"
        case scrambledLetters = "scrambled_letters"
        case correctWord = "correct_word"
        case hintImage = "hint_image"
        case referenceAudio = "reference_audio"
        case phonemesToCheck = "phonemes_to_check"
        case items
        case correctItemIndices = "correct_item_indices"
        case audio
        case audioUrl = "audio_url"
    }
}

// MARK: - MCQOption

struct MCQOption: Codable, Hashable, Identifiable {
    let id: String
    let textEn: String
    let textHi: String?

    enum CodingKeys: String, CodingKey {
        case id
        case textEn = "text_en"
        case textHi = "text_hi"
    }
}

// MARK: - MatchPair

struct MatchPair: Codable, Hashable {
    let leftEn: String
    let rightHi: String
    let audio: String?

    enum CodingKeys: String, CodingKey {
        case leftEn = "left_en"
        case rightHi = "right_hi"
        case audio
    }
}

// MARK: - PictureItem

struct PictureItem: Codable, Hashable {
    let word: String
    let image: String
    let audio: String?
    let isCorrect: Bool?

    enum CodingKeys: String, CodingKey {
        case word
        case image
        case audio
        case isCorrect = "is_correct"
    }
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
