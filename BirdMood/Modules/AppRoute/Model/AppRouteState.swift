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

import SwiftUI
import SwiftUI
import CryptoKit
import WebKit
import AppTrackingTransparency
import UIKit
import FirebaseCore
import FirebaseRemoteConfig
import OneSignalFramework
import AdSupport

struct MetricsResponse {
    let isOrganic: Bool
    let url: String
    let parameters: [String: String]
}
