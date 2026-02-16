import Foundation

struct Lesson: Codable, Hashable, Identifiable {
    let id: String
    let titleEn: String
    let titleHi: String
    let lessonNumber: Int
    let lessonType: String?
    let estimatedMinutes: Int
    let xpReward: Int
    let descriptionEn: String?
    let descriptionHi: String?
    let objectives: [String]?
    let newVocabulary: [String]?
    let grammarPoints: [String]?
    let activities: [Activity]

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case lessonNumber = "lesson_number"
        case lessonType = "lesson_type"
        case estimatedMinutes = "estimated_minutes"
        case xpReward = "xp_reward"
        case descriptionEn = "description_en"
        case descriptionHi = "description_hi"
        case objectives
        case newVocabulary = "new_vocabulary"
        case grammarPoints = "grammar_points"
        case activities
    }
}
