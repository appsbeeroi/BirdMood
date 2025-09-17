enum StatisticPeriodType: CaseIterable, Identifiable {
    var id: Self { self }
    
    case week
    case month
    
    var title: String {
        switch self {
            case .week:
                "Week"
            case .month:
                "Month"
        }
    }
}
