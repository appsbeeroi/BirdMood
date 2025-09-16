import Foundation

final class MoodViewModel: ObservableObject {
    
    private let preferencesStore = PreferencesStore.shared
    
    @Published private(set) var todayMood: Mood?
    @Published private(set) var allMoods: [Mood] = []
    
    func changeMoodFavorites() {
        todayMood?.isFavorite.toggle()
        
        Task { [weak self] in
            guard let self,
                  let todayMood = self.todayMood else { return }
            
            var allMoodsUD = self.preferencesStore.load([MoodUD].self, from: .mood) ?? []
            
            if let index = allMoodsUD.firstIndex(where: { $0.id == todayMood.id }) {
                allMoodsUD[index] = MoodUD(from: todayMood)
                
                self.preferencesStore.save(allMoodsUD, as: .mood)
            }
            
            let allMoods = allMoodsUD.map { Mood(from: $0 )}

            await MainActor.run {
                self.allMoods = allMoods
            }
        }
    }
    
    func save(_ mood: Mood) {
        Task { [weak self] in
            guard let self else { return }
            var allMoods = self.preferencesStore.load([MoodUD].self, from: .mood) ?? []
            
            if let index = allMoods.firstIndex(where: { $0.id == mood.id }) {
                allMoods[index] = MoodUD(from: mood)
            } else {
                allMoods.append(MoodUD(from: mood))
            }
            
            self.preferencesStore.save(allMoods, as: .mood)
            
            await MainActor.run {
                self.todayMood = mood
            }
        }
    }
    
    func save(_ moods: [Mood]) {
        Task { [weak self] in
            guard let self else { return }
            var allMoodsUD = self.preferencesStore.load([MoodUD].self, from: .mood) ?? []
            
            for mood in moods {
                if let index = allMoodsUD.firstIndex(where: { $0.id == mood.id }) {
                    allMoodsUD[index] = MoodUD(from: mood)
                }
            }
            
            preferencesStore.save(allMoodsUD, as: .mood)
            
            await MainActor.run {
                for mood in moods {
                    if let index = self.allMoods.firstIndex(where: { $0.id == mood.id }) {
                        self.allMoods[index] = mood
                    }
                }
            }
        }
    }
    
    func loadMood() {
        Task { [weak self] in
            guard let self else { return }
            let allMoodsUD = self.preferencesStore.load([MoodUD].self, from: .mood) ?? []
            let allMoods = allMoodsUD.map { Mood(from: $0 )}
            
            let calendar = Calendar.current
            
            await MainActor.run {
                if let todayMood = allMoodsUD.first(where: { calendar.isDate($0.date, inSameDayAs: Date())}) {
                    self.todayMood = Mood(from: todayMood)
                }
                
                self.allMoods = allMoods
            }
        }
    }
}
