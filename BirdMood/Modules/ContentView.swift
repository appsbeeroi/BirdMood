import SwiftUI

struct ContentView: View {
    
    @State private var isMainEnable = false
    
    var body: some View {
        if isMainEnable {
            AppRouteView()
        } else {
            SplashScreen(isMainEnable: $isMainEnable)
        }
    }
}
