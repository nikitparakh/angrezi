import Foundation

struct Module: Codable, Hashable, Identifiable {
    let id: String
    let titleEn: String
    let titleHi: String
    let moduleNumber: Int
    let totalLessons: Int?
    let descriptionEn: String?
    let descriptionHi: String?
    let lessons: [Lesson]

    enum CodingKeys: String, CodingKey {
        case id
        case titleEn = "title_en"
        case titleHi = "title_hi"
        case moduleNumber = "module_number"
        case totalLessons = "total_lessons"
        case descriptionEn = "description_en"
        case descriptionHi = "description_hi"
        case lessons
    }
}
