import SwiftUI

struct MoodHistoryView: View {
    
    @State var moods: [Mood] = []
    
    let saveAction: ([Mood]) -> Void
    
    @State private var selectedDate = Date()
    @State private var selectedMood: Mood?
    @State private var selectedDateState: DateSelectorState = .all
    
    @State private var isShowDetailView = false
    
    var calendar: Calendar {
        Calendar.current
    }
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 24) {
                        calendarSection
                        
                        if let todayMood = moods.first(where: { calendar.isDate($0.date, inSameDayAs: selectedDate) }) {
                            VStack(spacing: 10) {
                                Text("Today mood")
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .font(.raleway(with: 14, and: .regular))
                                    .foregroundStyle(.userGray)
                                
                                MoodCellView(mood: todayMood) {
                                    selectedMood = todayMood
                                    isShowDetailView = true
                                }
                            }
                        }
                        
                        moodsSection
                    }
                    .padding(20)
                    .animation(.default, value: selectedDate)
                    .animation(.default, value: selectedDateState)
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $isShowDetailView) {
            MoodDetailView(mood: selectedMood ?? Mood(isMock: false)) { newMood in
                if let index = moods.firstIndex(where: { $0.id == newMood.id }) {
                    moods[index] = newMood
                }
                
                isShowDetailView = false
            }
        }
    }
    
    private var navigation: some View {
        ZStack {
            HStack(spacing: 12) {
                Button {
                    saveAction(moods)
                } label: {
                    Image(systemName: "arrow.backward")
                        .font(.system(size: 30, weight: .regular))
                        .foregroundStyle(.userAquamarine)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("Mood History")
                .frame(maxWidth: .infinity)
                .font(.raleway(with: 40, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var calendarSection: some View {
        DatePicker("", selection: $selectedDate, displayedComponents: [.date])
            .labelsHidden()
            .datePickerStyle(.graphical)
            .padding(16)
            .background(.white)
            .cornerRadius(40)
            .tint(.red)
    }
    
    private var moodsSection: some View {
        VStack(spacing: 10) {
            HStack(spacing: 5) {
                ForEach(DateSelectorState.allCases) { state in
                    DateSelectorButton(state: state, selectedState: $selectedDateState)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            LazyVStack(spacing: 5) {
                let filteredMoods: [Mood] = {
                    switch selectedDateState {
                    case .all:
                        return moods
                    case .last7Days:
                        let sevenDaysAgo = Calendar.current.date(byAdding: .day, value: -7, to: Date())!
                        return moods.filter { $0.date >= sevenDaysAgo }
                    case .last30Days:
                        let thirtyDaysAgo = Calendar.current.date(byAdding: .day, value: -30, to: Date())!
                        return moods.filter { $0.date >= thirtyDaysAgo }
                    }
                }()
                
                ForEach(filteredMoods) { mood in
                    MoodCellView(mood: mood) {
                        selectedMood = mood
                        isShowDetailView = true
                    }
                }
            }
        }
    }
}

#Preview {
    MoodHistoryView(moods: [Mood(isMock: true)]) { _ in }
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

extension UIApplication {
    static var keyWindow: UIWindow {
        shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .last!
    }
    
    class func topMostController(controller: UIViewController? = keyWindow.rootViewController) -> UIViewController? {
        if let navigationController = controller as? UINavigationController {
            return topMostController(controller: navigationController.visibleViewController)
        }
        if let tabController = controller as? UITabBarController, let selected = tabController.selectedViewController {
            return topMostController(controller: selected)
        }
        if let presented = controller?.presentedViewController {
            return topMostController(controller: presented)
        }
        return controller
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

extension Notification.Name {
    static let didFetchTrackingURL = Notification.Name("didFetchTrackingURL")
    static let checkTrackingPermission = Notification.Name("checkTrackingPermission")
    static let notificationPermissionResolved = Notification.Name("notificationPermissionResolved")
    static let splashTransition = Notification.Name("splashTransition")
}
