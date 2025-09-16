enum FontWeight {
    case regular
    case medium
    case semibold
    case bold
    
    var name: String {
        switch self {
            case .regular:
                "Raleway-Regular"
            case .medium:
                "Raleway-Medium"
            case .semibold:
                "Raleway-SemiBold"
            case .bold:
                "Raleway-Bold"
        }
    }
}
