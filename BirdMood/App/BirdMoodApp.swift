import SwiftUI

@main
struct BirdMoodApp: App {
    
    @State private var isMainEnable = false
    
    var body: some Scene {
        WindowGroup {
            Group {
                if isMainEnable {
                    AppRouteView()
                } else {
                    SplashScreen(isMainEnable: $isMainEnable)
                }
            }
            .onAppear {
                Task {
                    await NotificationCenterService.shared.requestPermission()
                }
            }
        }
    }
}


