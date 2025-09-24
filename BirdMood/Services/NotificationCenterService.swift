import UserNotifications
import UIKit

final class NotificationCenterService {
    
    static let shared = NotificationCenterService()
    private init() {}
    
    enum Status {
        case authorized
        case denied
        case notDetermined
    }
    
    var permissionStatus: Status {
        get async {
            let settings = await UNUserNotificationCenter.current().notificationSettings()
            
            switch settings.authorizationStatus {
            case .authorized, .provisional:
                return .authorized
            case .denied:
                return .denied
            case .notDetermined:
                return .notDetermined
            default:
                return .denied
            }
        }
    }
    
    @discardableResult
    func requestPermission() async -> Bool {
        do {
            return try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .sound, .badge])
        } catch {
            return false
        }
    }
}
