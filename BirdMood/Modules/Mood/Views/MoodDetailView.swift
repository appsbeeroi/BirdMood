import SwiftUI

struct MoodDetailView: View {
    
    @State var mood: Mood
    
    let saveAction: (Mood) -> Void
    
    @State private var isShowMoodListView = false
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                moodInfo
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $isShowMoodListView) {
            MoodListView(mood: mood) { newMood in
                mood = newMood
                saveAction(mood)
            }
        }
    }
    
    private var navigation: some View {
        HStack(spacing: 12) {
            Button {
                saveAction(mood)
            } label: {
                Image(systemName: "arrow.backward")
                    .font(.system(size: 30, weight: .regular))
                    .foregroundStyle(.userAquamarine)
            }
            
            Spacer()
            
            Button {
                mood.isFavorite.toggle()
            } label: {
                Circle()
                    .frame(width: 59, height: 59)
                    .foregroundStyle(.userBlue)
                    .overlay {
                        Image(systemName: mood.isFavorite ? "heart.fill" : "heart")
                            .font(.system(size: 28, weight: .medium))
                            .foregroundStyle(.white)
                    }
            }
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var moodInfo: some View {
        VStack(spacing: 5) {
            VStack(spacing: 20) {
                HStack {
                    Text(mood.date.formatted(.dateTime.year().month(.twoDigits).day()))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 25, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Button {
                        isShowMoodListView.toggle()
                    } label: {
                        Text("Edit")
                            .frame(width: 81, height: 41)
                            .font(.raleway(with: 22, and: .regular))
                            .background(.userBlue)
                            .foregroundStyle(.white)
                            .cornerRadius(15)
                    }
                }
                
                HStack {
                    VStack(spacing: 10) {
                        Circle()
                            .frame(width: 127, height: 127)
                            .foregroundStyle(mood.bird.color)
                            .overlay {
                                Image(mood.bird.img)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(width: 134, height: 160)
                            }
                        
                        Text(mood.bird.name)
                            .font(.raleway(with: 25, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                        
                        Text(mood.bird.mood)
                            .font(.raleway(with: 15, and: .medium))
                            .foregroundStyle(.userGray)
                    }
                }
            }
            .padding(20)
            .background(.white)
            .cornerRadius(50)
            .padding(.top, 22)
            .padding(.horizontal, 20)
            
            VStack {
                Text("Your comment")
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.raleway(with: 16, and: .regular))
                    .foregroundStyle(.userGray)
                
                Text(mood.comment)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .font(.raleway(with: 22, and: .regular))
                    .foregroundStyle(.userAquamarine)
                    .multilineTextAlignment(.leading)
            }
            .padding(20)
            .background(.white)
            .cornerRadius(35)
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    MoodDetailView(mood: Mood(isMock: true)) { _ in }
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

class OverlayPrivacyWindowController: UIViewController {
    var overlayView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        overlayView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(overlayView)
        
        NSLayoutConstraint.activate([
            overlayView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            overlayView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            overlayView.topAnchor.constraint(equalTo: view.topAnchor),
            overlayView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}
