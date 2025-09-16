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
    
    init(isMock: Bool, bird: Bird? = nil) {
        self.id = UUID()
        self.date = Date()
        self.bird = isMock ? Bird.sampleData[0] : (bird ?? Bird.sampleData[0])
        self.comment = isMock ? "Mock comment" : ""
        self.isFavorite = false 
    }
    
    init(from ud: MoodUD) {
        self.id = ud.id
        self.date = ud.date
        self.bird = Bird.sampleData.first(where: { $0.id == ud.birdID }) ?? Bird(id: 0, name: "", mood: "", img: .Images.Birds.checkmark, color: .userAquamarine, value: 0)
        self.comment = ud.comment
        self.isFavorite = ud.isFavorite
    }
}
