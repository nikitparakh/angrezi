import SwiftUI

enum Route: Hashable {
    case courseList
    case moduleList(courseId: String)
    case lessonList(courseId: String, moduleId: String)
    case lessonPlayer(courseId: String, moduleId: String, lessonId: String)
    case lessonComplete(lessonId: String, score: Int, xp: Int)
    case reviewSession
    case vocabularyBrowser
    case vocabularyDetail(vocabularyId: String)
    case conversation
    case settings
    case profile
    case onboarding
}
