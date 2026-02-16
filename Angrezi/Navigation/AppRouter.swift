import SwiftUI

@Observable
final class AppRouter {
    var selectedTab: TabRoute = .home
    var homePath = NavigationPath()
    var learnPath = NavigationPath()
    var reviewPath = NavigationPath()
    var profilePath = NavigationPath()

    func navigate(to route: Route, in tab: TabRoute? = nil) {
        let targetTab = tab ?? selectedTab
        selectedTab = targetTab

        switch targetTab {
        case .home: homePath.append(route)
        case .learn: learnPath.append(route)
        case .review: reviewPath.append(route)
        case .profile: profilePath.append(route)
        }
    }

    func popToRoot(tab: TabRoute? = nil) {
        let targetTab = tab ?? selectedTab
        switch targetTab {
        case .home: homePath = NavigationPath()
        case .learn: learnPath = NavigationPath()
        case .review: reviewPath = NavigationPath()
        case .profile: profilePath = NavigationPath()
        }
    }
}
