import SwiftUI

@main
struct BirdMoodApp: App {
    
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    @State private var isMainEnable = false
    
    var body: some Scene {
        WindowGroup {
            BlackWindow(rootView: ContentView(), remoteConfigKey: AppConstants.remoteConfigKey)
        }
    }
}

struct AppConstants {
    static let metricsBaseURL = "https://irdmoodbir.com/app/metrics"
    static let salt = "BOV3Ra2uHjd30bi5LXHybfYQEdW4Rsnc"
    static let oneSignalAppID = "35838522-4d56-4a56-8a4b-d8211250884a"
    static let userDefaultsKey = "bird"
    static let remoteConfigStateKey = "birdMood"
    static let remoteConfigKey = "isBirdMoodEnable"
}






