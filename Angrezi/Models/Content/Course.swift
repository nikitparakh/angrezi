import Foundation

struct Course: Codable, Hashable, Identifiable {
    let id: String
    let titleEn: String
    let titleHi: String
    let titleHiRoman: String?
    let cefrLevel: String?
    let courseNumber: Int?
    let descriptionEn: String?
    let descriptionHi: String?
    let estimatedHours: Int?
    let totalLessons: Int?
    let icon: String?
    let colorTheme: String?
    let prerequisites: [String]?
    let modules: [Module]

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case titleHiRoman = "title_hi_roman"
        case cefrLevel = "cefr_level"
        case courseNumber = "course_number"
        case descriptionEn = "description_en"
        case descriptionHi = "description_hi"
        case estimatedHours = "estimated_hours"
        case totalLessons = "total_lessons"
        case icon
        case colorTheme = "color_theme"
        case prerequisites
        case modules
    }
}
