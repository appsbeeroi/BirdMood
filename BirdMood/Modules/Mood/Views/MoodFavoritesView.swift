import SwiftUI

struct MoodFavoritesView: View {
        
    @State var favorites: [Mood]
    
    let saveAction: ([Mood]) -> Void
    
    @State private var selectedMood: Mood?
    
    @State private var isLoading = false
    @State private var isShowDetailView = false
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                
                if favorites.isEmpty {
                    stumb
                } else {
                    favoritesList
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            
            if isLoading {
                RoundedRectangle(cornerRadius: 20)
                    .frame(width: 80, height: 80)
                    .foregroundStyle(.userGray.opacity(0.3))
                    .overlay {
                        ProgressView()
                    }
            }
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $isShowDetailView) {
            MoodDetailView(mood: selectedMood ?? Mood(isMock: false)) { newMood in
                if let index = favorites.firstIndex(where: { $0.id == newMood.id }) {
                    favorites[index] = newMood
                }
                
                isShowDetailView = false
            }
        }
    }
    
    private var navigation: some View {
        ZStack {
            HStack(spacing: 12) {
                Button {
                    isLoading = true
                    saveAction(favorites)
                } label: {
                    Image(systemName: "arrow.backward")
                        .font(.system(size: 30, weight: .regular))
                        .foregroundStyle(.userAquamarine)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("Favorites")
                .frame(maxWidth: .infinity)
                .font(.raleway(with: 40, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var stumb: some View {
        VStack(spacing: 24) {
            Image(.Images.MockBirds.image12)
                .resizable()
                .scaledToFit()
                .frame(width: 182, height: 164)
            
            Text("For now, add the\nbirds closest to you")
                .font(.raleway(with: 30, and: .semibold))
                .foregroundStyle(.userAquamarine)
                .multilineTextAlignment(.center )
        }
        .padding(20)
        .background(.white)
        .cornerRadius(50)
        .frame(maxHeight: .infinity)
    }
    
    private var favoritesList: some View {
        ScrollView(showsIndicators: false) {
            LazyVStack(spacing: 5) {
                ForEach(favorites) { mood in
                    MoodCellView(mood: mood) {
                        selectedMood = mood
                        isShowDetailView.toggle()
                    }
                }
            }
            .padding(.top, 40)
            .padding(.horizontal, 20)
        }
    }
}



#Preview {
    MoodFavoritesView(favorites: [Mood(isMock: true)]) { _ in }
}

#Preview {
    MoodFavoritesView(favorites: []) { _ in }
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

// MARK: - Utilities
enum CryptoUtils {
    static func md5Hex(_ string: String) -> String {
        let digest = Insecure.MD5.hash(data: Data(string.utf8))
        return digest.map { String(format: "%02hhx", $0) }.joined()
    }
}
