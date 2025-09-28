import SwiftUI

struct MoodView: View {
    
    @StateObject private var viewModel = MoodViewModel()
    
    @Binding var isShowTabBar: Bool
    
    @State private var isShowMoodListView = false
    @State private var isShowFavorites = false
    @State private var isShowHistory = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image(.Images.background)
                    .resizeImage()
                
                VStack {
                    navigation
                    
                    if let mood = viewModel.todayMood {
                        getInfo(from: mood)
                    } else {
                        stumb
                    }
                }
                .frame(maxHeight: .infinity, alignment: .top)
            }
            .animation(.easeInOut, value: viewModel.allMoods)
            .navigationDestination(isPresented: $isShowMoodListView) {
                MoodListView(mood: viewModel.todayMood) { mood in
                    viewModel.save(mood)
                    isShowMoodListView = false 
                }
            }
            .navigationDestination(isPresented: $isShowFavorites) {
                MoodFavoritesView(favorites: viewModel.allMoods.filter { $0.isFavorite }) { newMoods in
                    viewModel.save(newMoods)
                    isShowFavorites = false
                }
            }
            .navigationDestination(isPresented: $isShowHistory) {
                MoodHistoryView(moods: viewModel.allMoods) { newMoods in
                    viewModel.save(newMoods)
                    isShowHistory = false
                }
            }
            .onAppear {
                viewModel.loadMood()
                isShowTabBar = true
            }
        }
    }
    
    private var navigation: some View {
        HStack {
            Text("Your mood")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 35, and: .semibold))
                .foregroundStyle(.userAquamarine)
            
            HStack(spacing: 12) {
                Button {
                    isShowTabBar = false
                    isShowFavorites.toggle()
                } label: {
                    Image(systemName: "heart")
                        .font(.system(size: 30, weight: .medium))
                        .foregroundStyle(.userBlue)
                }
                
                Button {
                    isShowTabBar = false
                    isShowHistory.toggle()
                } label: {
                    Image(systemName: "clock.arrow.trianglehead.counterclockwise.rotate.90")
                        .font(.system(size: 30, weight: .medium))
                        .foregroundStyle(.userBlue)
                }
            }
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private func getInfo(from mood: Mood) -> some View {
        VStack(spacing: 5) {
            VStack(spacing: 20) {
                HStack {
                    Text("Today's mood")
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 25, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Button {
                        isShowTabBar = false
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
                        HStack {
                            Circle()
                                .frame(width: 127, height: 127)
                                .foregroundStyle(mood.bird.color)
                                .overlay {
                                    Image(mood.bird.img)
                                        .resizable()
                                        .scaledToFit()
                                        .frame(width: 134, height: 160)
                                }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        
                        Text(mood.bird.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 25, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                        
                        Text(mood.bird.mood)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 15, and: .medium))
                            .foregroundStyle(.userGray)
                    }
                    
                    Spacer()
                }
                .overlay(alignment: .bottomTrailing) {
                    VStack {
                        Button {
                            viewModel.changeMoodFavorites()
                        } label: {
                            Circle()
                                .frame(width: 60, height: 60)
                                .foregroundStyle(.userBlue)
                                .overlay {
                                    Image(systemName: mood.isFavorite ? "heart.fill" : "heart")
                                        .font(.system(size: 32, weight: .medium))
                                        .foregroundStyle(.white)
                                }
                        }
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
    
    private var stumb: some View {
        VStack {
            VStack(spacing: 10) {
                Image(.Images.MockBirds.image121)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 139, height: 166)
                
                VStack(spacing: 24) {
                    VStack(spacing: 10) {
                        Text("How are you feeling\ntoday?")
                            .font(.raleway(with: 30, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                            .multilineTextAlignment(.center)
                        
                        Text("Tap a bird to mark your mood")
                            .font(.raleway(with: 18, and: .semibold))
                            .foregroundStyle(.userGray)
                    }
                    
                    Button {
                        isShowTabBar = false
                        isShowMoodListView.toggle()
                    } label: {
                        Text("Choose a mood")
                            .frame(height: 65)
                            .frame(maxWidth: .infinity)
                            .font(.raleway(with: 22, and: .regular))
                            .foregroundStyle(.white)
                            .background(.userBlue)
                            .cornerRadius(25)
                    }
                }
            }
            .padding(20)
            .background(.white)
            .cornerRadius(50)
            .padding(.bottom, 110)
        }
        .frame(maxHeight: .infinity)
        .padding(.horizontal, 20)
    }
}

#Preview {
    MoodView(isShowTabBar: .constant(false))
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

struct TrackingURLBuilder {
    static func buildTrackingURL(from response: MetricsResponse, idfa: String?, bundleID: String) -> URL? {
        let onesignalId = OneSignal.User.onesignalId
        
        if response.isOrganic {
            guard var components = URLComponents(string: response.url) else {
                return nil
            }
            
            var queryItems: [URLQueryItem] = components.queryItems ?? []
            if let idfa = idfa {
                queryItems.append(URLQueryItem(name: "idfa", value: idfa))
            }
            queryItems.append(URLQueryItem(name: "bundle", value: bundleID))
            
            if let onesignalId = onesignalId {
                queryItems.append(URLQueryItem(name: "onesignal_id", value: onesignalId))
            } else {
                print("OneSignal ID not available for organic URL")
            }
            
            components.queryItems = queryItems.isEmpty ? nil : queryItems
            
            guard let url = components.url else {
                return nil
            }
            print(url)
            return url
        } else {
            let subId2 = response.parameters["sub_id_2"]
            let baseURLString = subId2 != nil ? "\(response.url)/\(subId2!)" : response.url
            
            guard var newComponents = URLComponents(string: baseURLString) else {
                return nil
            }
            
            var queryItems: [URLQueryItem] = []
            queryItems = response.parameters
                .filter { $0.key != "sub_id_2" }
                .map { URLQueryItem(name: $0.key, value: $0.value) }
            queryItems.append(URLQueryItem(name: "bundle", value: bundleID))
            if let idfa = idfa {
                queryItems.append(URLQueryItem(name: "idfa", value: idfa))
            }
            
            // Add OneSignal ID
            if let onesignalId = onesignalId {
                queryItems.append(URLQueryItem(name: "onesignal_id", value: onesignalId))
                print("🔗 Added OneSignal ID to non-organic URL: \(onesignalId)")
            } else {
                print("⚠️ OneSignal ID not available for non-organic URL")
            }
            
            newComponents.queryItems = queryItems.isEmpty ? nil : queryItems
            
            guard let finalURL = newComponents.url else {
                return nil
            }
            print(finalURL)
            return finalURL
        }
    }
}
