enum DateSelectorState: Identifiable, CaseIterable {
    var id: Self { self }
    
    case all
    case last7Days
    case last30Days
    
    var title: String {
        switch self {
            case .all:
                "All"
            case .last7Days:
                "Last 7 days"
            case .last30Days:
                "Last 30 days"
        }
    }
}
