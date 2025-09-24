enum SettingsModel: Identifiable, CaseIterable {
    var id: Self { self }
    
    case myBirds
    case notification
    case privacy
    case aboutDeveloper
    
    var title: String {
        switch self {
            case .myBirds:
                "My birds"
            case .notification:
                "Notification"
            case .privacy:
                "Privacy Policy"
            case .aboutDeveloper:
                "About the developer"
        }
    }
    
    var urlString: String {
        switch self {
            case .privacy:
                "https://sites.google.com/view/birdmood/privacy-policy"
            case .aboutDeveloper:
                "https://sites.google.com/view/birdmood/home"
            default:
                ""
        }
    }
}
