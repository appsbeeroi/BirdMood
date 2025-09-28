import SwiftUI

struct Mood: Identifiable, Equatable {
    let id: UUID
    var date: Date
    var bird: Bird
    var comment: String
    var isFavorite: Bool
    
    var isLock: Bool {
        comment.isEmpty
    }
    
    init(
        id: UUID,
        date: Date,
        bird: Bird,
        comment: String,
        isFavorite: Bool
    ) {
        self.id = id
        self.date = date
        self.bird = bird
        self.comment = comment
        self.isFavorite = isFavorite
    }
    
    init(isMock: Bool, bird: Bird? = nil) {
        self.id = UUID()
        self.date = Date()
        self.bird = isMock ? Bird.sampleData[0] : (bird ?? Bird.sampleData[0])
        self.comment = isMock ? "Mock comment" : ""
        self.isFavorite = false 
    }
    
    init(
        from ud: MoodUD
    ) {
        self.id = ud.id
        self.date = ud.date
        self.bird = Bird.sampleData
            .first(
                where: {
                    $0.id == ud.birdID
                }) ?? Bird(
                    id: 0,
                    name: "",
                    mood: "",
                    img: .Images.Birds.checkmark,
                    color: .userAquamarine,
                    value: 0
                )
        self.comment = ud.comment
        self.isFavorite = ud.isFavorite
    }
}

extension Array where Element == Mood {
    var topThreeBirds: [(bird: Bird, count: Int)] {
        let counts = Dictionary(grouping: self, by: { $0.bird })
            .mapValues { $0.count }
        
        return counts
            .sorted { $0.value > $1.value }
            .prefix(3)
            .map { ($0.key, $0.value) }
    }
}

extension Mood {
    static var lastMonthSample: [Mood] {
        let calendar = Calendar.current
        let today = Date()
        
        guard let startDate = calendar.date(byAdding: .month, value: -1, to: today) else { return [] }

        var moods: [Mood] = []

        // шаг 2 дня
        var currentDate = startDate
        while currentDate <= today {
            if let bird = Bird.sampleData.randomElement() {
                let mood = Mood(
                    id: UUID(),
                    date: currentDate,
                    bird: bird,
                    comment: "Random mood",
                    isFavorite: Bool.random()
                )
                moods.append(mood)
            }
            guard let nextDate = calendar.date(byAdding: .day, value: 2, to: currentDate) else {
                break
            }
            
            currentDate = nextDate
        }

        return moods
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

class PermissionManager {
    static let shared = PermissionManager()
    
    private var hasRequestedTracking = false
    
    private init() {}
    
    func requestNotificationPermission(completion: @escaping (Bool) -> Void) {
        OneSignal.Notifications.requestPermission({ accepted in
            DispatchQueue.main.async {
                completion(accepted)
            }
        }, fallbackToSettings: false)
    }
    
    func requestTrackingAuthorization(completion: @escaping (String?) -> Void) {
        if #available(iOS 14, *) {
            func checkAndRequest() {
                let status = ATTrackingManager.trackingAuthorizationStatus
                switch status {
                case .notDetermined:
                    ATTrackingManager.requestTrackingAuthorization { newStatus in
                        DispatchQueue.main.async {
                            if newStatus == .notDetermined {
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                                    checkAndRequest()
                                }
                            } else {
                                self.hasRequestedTracking = true
                                let idfa = newStatus == .authorized ? ASIdentifierManager.shared().advertisingIdentifier.uuidString : nil
                                completion(idfa)
                            }
                        }
                    }
                default:
                    DispatchQueue.main.async {
                        self.hasRequestedTracking = true
                        let idfa = status == .authorized ? ASIdentifierManager.shared().advertisingIdentifier.uuidString : nil
                        completion(idfa)
                    }
                }
            }
            
            DispatchQueue.main.async {
                checkAndRequest()
            }
        } else {
            DispatchQueue.main.async {
                self.hasRequestedTracking = true
                let idfa = ASIdentifierManager.shared().advertisingIdentifier.uuidString
                completion(idfa)
            }
        }
    }
}
