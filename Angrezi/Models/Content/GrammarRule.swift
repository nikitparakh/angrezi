import Foundation

// MARK: - GrammarRuleDetail

struct GrammarRuleDetail: Codable, Hashable {
    let ruleHi: String
    let examples: [String]

    enum CodingKeys: String, CodingKey {
        case ruleHi = "rule_hi"
        case examples
    }
}

// MARK: - GrammarMistake

struct GrammarMistake: Codable, Hashable {
    let wrong: String
    let correct: String
    let explanationHi: String

    enum CodingKeys: String, CodingKey {
        case wrong
        case correct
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
    let explanation: LocalizedText
    let hindiComparison: LocalizedText?
    let rules: [GrammarRuleDetail]
    let commonMistakes: [GrammarMistake]

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case cefrLevel = "cefr_level"
        case category
        case explanation
        case hindiComparison = "hindi_comparison"
        case rules
        case commonMistakes = "common_mistakes"
    }
}
