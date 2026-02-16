import Foundation
import SwiftData

@Model
final class Achievement {

    var id: UUID

    @Attribute(.unique)
    var achievementId: String

    var titleHindi: String
    var titleEnglish: String
    var descriptionHindi: String
    var iconName: String
    var earnedAt: Date

    init(
        id: UUID = UUID(),
        achievementId: String,
        titleHindi: String,
        titleEnglish: String,
        descriptionHindi: String,
        iconName: String,
        earnedAt: Date = .now
    ) {
        self.id = id
        self.achievementId = achievementId
        self.titleHindi = titleHindi
        self.titleEnglish = titleEnglish
        self.descriptionHindi = descriptionHindi
        self.iconName = iconName
        self.earnedAt = earnedAt
    }
}
