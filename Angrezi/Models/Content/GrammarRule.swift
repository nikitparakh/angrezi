import Foundation

// MARK: - GrammarExample

struct GrammarExample: Codable, Hashable {
    let en: String
    let hi: String
    let transliteration: String?
}

// MARK: - GrammarRuleDetail

struct GrammarRuleDetail: Codable, Hashable {
    let ruleEn: String?
    let ruleHi: String
    let examples: [GrammarExample]

    enum CodingKeys: String, CodingKey {
        case ruleEn = "rule_en"
        case ruleHi = "rule_hi"
        case examples
    }
}

// MARK: - GrammarMistake

struct GrammarMistake: Codable, Hashable {
    let mistakeEn: String?
    let mistakeHi: String?
    let incorrect: String
    let correct: String
    let explanationEn: String?
    let explanationHi: String?

    enum CodingKeys: String, CodingKey {
        case mistakeEn = "mistake_en"
        case mistakeHi = "mistake_hi"
        case incorrect
        case correct
        case explanationEn = "explanation_en"
        case explanationHi = "explanation_hi"
    }
}

// MARK: - GrammarRule

struct GrammarRule: Codable, Hashable, Identifiable {
    let id: String
    let titleEn: String
    let titleHi: String
    let cefrLevel: String
    let category: String
    let descriptionEn: String?
    let descriptionHi: String?
    let hindiComparison: String?
    let rules: [GrammarRuleDetail]
    let commonMistakes: [GrammarMistake]

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case cefrLevel = "cefr_level"
        case category
        case descriptionEn = "description_en"
        case descriptionHi = "description_hi"
        case hindiComparison = "hindi_comparison"
        case rules
        case commonMistakes = "common_mistakes"
    }
}
