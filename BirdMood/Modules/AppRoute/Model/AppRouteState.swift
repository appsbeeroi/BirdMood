import UIKit

enum AppRouteState: Identifiable, CaseIterable {
    var id: Self { self }
    
    case mood
    case statistics
    case settings
    
    var title: String {
        switch self {
            case .mood:
                "Your mood"
            case .statistics:
                "Statistics"
            case .settings:
                "Settings"
        }
    }
    
    var icon: ImageResource {
        switch self {
            case .mood:
                    .Images.AppRoute.mood
            case .statistics:
                    .Images.AppRoute.statistics
            case .settings:
                    .Images.AppRoute.settings
        }
    }
}
