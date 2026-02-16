import Foundation

// MARK: - VocabAudio

struct VocabAudio: Codable, Hashable {
    let wordNormal: String?
    let wordSlow: String?
    let sentence: String?

    enum CodingKeys: String, CodingKey {
        case wordNormal = "word_normal"
        case wordSlow = "word_slow"
        case sentence
    }
}

// MARK: - ExampleSentence

struct ExampleSentence: Codable, Hashable {
    let en: String
    let hi: String
    let transliteration: String?
    let audio: String?
    let level: String?
}

// MARK: - VocabularyEntry

struct VocabularyEntry: Codable, Hashable, Identifiable {
    let id: String
    let englishWord: String
    let hindiTranslation: String
    let hindiTransliteration: String
    let phoneticIpa: String?
    let phoneticSimple: String?
    let hindiPronunciationGuide: String?
    let partOfSpeech: String
    let cefrLevel: String
    let difficulty: Int
    let categories: [String]
    let tags: [String]
    let audio: VocabAudio?
    let exampleSentences: [ExampleSentence]
    let relatedWords: [String]
    let commonCollocations: [String]
    let culturalNote: LocalizedText?

    enum CodingKeys: String, CodingKey {
        case id
        case englishWord = "english_word"
        case hindiTranslation = "hindi_translation"
        case hindiTransliteration = "hindi_transliteration"
        case phoneticIpa = "phonetic_ipa"
        case phoneticSimple = "phonetic_simple"
        case hindiPronunciationGuide = "hindi_pronunciation_guide"
        case partOfSpeech = "part_of_speech"
        case cefrLevel = "cefr_level"
        case difficulty
        case categories
        case tags
        case audio
        case exampleSentences = "example_sentences"
        case relatedWords = "related_words"
        case commonCollocations = "common_collocations"
        case culturalNote = "cultural_note"
    }
}
