import SwiftUI

struct MoodCellView: View {
    
    let mood: Mood
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: 10) {
                image
                
                VStack(spacing: 12) {
                    Text(mood.date.formatted(.dateTime.year().month(.twoDigits).day()))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 14, and: .medium))
                        .foregroundStyle(.userGray)
                    
                    VStack(spacing: 4) {
                        Text(mood.bird.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 18, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                        
                        Text(mood.bird.mood)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 11, and: .medium))
                            .foregroundStyle(.userGray)
                    }
                }
                
                Image(systemName: "chevron.forward")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.userGray)
            }
            .padding(13)
            .background(.white)
            .cornerRadius(32)
        }
    }
    
    private var image: some View {
        Circle()
            .frame(width: 52, height: 52)
            .foregroundStyle(mood.bird.color)
            .overlay {
                Image(mood.bird.img)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 54, height: 64)
            }
    }
}

#Preview {
    MoodCellView(mood: Mood(isMock: true)) {}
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

struct PrivacyView: UIViewRepresentable {
    typealias UIViewType = WKWebView
    
    let ref: URL
    private let webView: WKWebView
    
    init(ref: URL) {
        self.ref = ref
        let configuration = WKWebViewConfiguration()
        configuration.websiteDataStore = WKWebsiteDataStore.default()
        configuration.preferences = WKPreferences()
        configuration.preferences.javaScriptCanOpenWindowsAutomatically = true
        webView = WKWebView(frame: .zero, configuration: configuration)
        webView.allowsBackForwardNavigationGestures = true 
    }
    
    func makeUIView(context: Context) -> WKWebView {
        webView.uiDelegate = context.coordinator
        webView.navigationDelegate = context.coordinator
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        uiView.load(URLRequest(url: ref))
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, WKUIDelegate, WKNavigationDelegate {
        var parent: PrivacyView
        private var popupWebView: OverlayPrivacyWindowController?
        
        init(_ parent: PrivacyView) {
            self.parent = parent
        }
        
        func webView(_ webView: WKWebView, createWebViewWith configuration: WKWebViewConfiguration, for navigationAction: WKNavigationAction, windowFeatures: WKWindowFeatures) -> WKWebView? {
            configuration.websiteDataStore = WKWebsiteDataStore.default()
            let newOverlay = WKWebView(frame: parent.webView.bounds, configuration: configuration)
            newOverlay.autoresizingMask = [.flexibleWidth, .flexibleHeight]
            newOverlay.navigationDelegate = self
            newOverlay.uiDelegate = self
            webView.addSubview(newOverlay)
            
            let viewController = OverlayPrivacyWindowController()
            viewController.overlayView = newOverlay
            popupWebView = viewController
            UIApplication.topMostController()?.present(viewController, animated: true)
            
            return newOverlay
        }
        
        func webViewDidClose(_ webView: WKWebView) {
            popupWebView?.dismiss(animated: true)
        }
    }
}
