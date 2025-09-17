import UIKit
import Combine

final class StatisticViewModel: ObservableObject {
    
    private let preferencesStore = PreferencesStore.shared
    
    @Published var selectedPeriodType: StatisticPeriodType = .week
    
    @Published private(set) var moods: [Mood] = []
    
    private(set) var baseMoods: [Mood] = []
    
    private var cancellable = Set<AnyCancellable>()
    
    init() {
        observePeriod()
    }
    
    func loadBirds() {
        Task { [weak self] in
            guard let self else { return }
            let allMoodsUD = self.preferencesStore.load([MoodUD].self, from: .mood) ?? []
//            let allMoods = allMoodsUD.map { Mood(from: $0 )}
            let allMoods = Mood.lastMonthSample
            let calendar = Calendar.current
            
            guard let preiousDate = calendar.date(
                byAdding: .day,
                value: selectedPeriodType == .week ? -7 : -30,
                to: Date()
            ) else {
                return
            }
            
            
            let filteredMoods = allMoods.filter { $0.date >= preiousDate }
            
            await MainActor.run {
                self.baseMoods = allMoods
                self.moods = filteredMoods.sorted { $0.date > $1.date }
            }
        }
    }
    
    private func filterMoods(with type: StatisticPeriodType) {
        let calendar = Calendar.current
        
        guard let previousDate = calendar.date(
            byAdding: .day,
            value: type == .week ? -7 : -30,
            to: Date()
        ) else {
            return
        }
        
        let filteredMoods = baseMoods.filter { $0.date >= previousDate }
        
        moods = filteredMoods
    }
    
    private func observePeriod() {
        $selectedPeriodType
            .sink { [weak self] type in
                guard let self else { return }
                self.filterMoods(with: type)
            }
            .store(in: &cancellable)
    }
}
