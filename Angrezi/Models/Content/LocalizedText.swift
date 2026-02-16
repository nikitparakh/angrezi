import Foundation

// MARK: - LocalizedText

struct LocalizedText: Codable, Hashable {
    let en: String?
    let hi: String?
    let transliteration: String?

    // MARK: Display Helpers

    var displayHindi: String { hi ?? transliteration ?? en ?? "" }
    var displayEnglish: String { en ?? "" }
}
