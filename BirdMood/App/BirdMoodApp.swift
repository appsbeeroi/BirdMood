import SwiftUI

@main
struct BirdMoodApp: App {
    
    @State private var isMainEnable = false
    
    var body: some Scene {
        WindowGroup {
            if isMainEnable {
                AppRouteView()
            } else {
                SplashScreen(isMainEnable: $isMainEnable)
            }
        }
    }
}


