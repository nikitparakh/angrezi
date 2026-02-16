import SwiftUI

enum TabRoute: Int, CaseIterable, Identifiable {
    case home = 0
    case learn = 1
    case review = 2
    case profile = 3

    var id: Int { rawValue }

    var titleHindi: String {
        switch self {
        case .home: "घर"
        case .learn: "सीखो"
        case .review: "दोहराएं"
        case .profile: "मेरा"
        }
    }

    var titleEnglish: String {
        switch self {
        case .home: "Home"
        case .learn: "Learn"
        case .review: "Review"
        case .profile: "Profile"
        }
    }

    var iconName: String {
        switch self {
        case .home: "house.fill"
        case .learn: "book.fill"
        case .review: "arrow.clockwise"
        case .profile: "person.fill"
        }
    }
}
