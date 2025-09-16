import Foundation

struct MoodUD: Codable {
    let id: UUID
    let date: Date
    let birdID: Int
    let comment: String
    var isFavorite: Bool
    
    init(from model: Mood) {
        self.id = model.id
        self.date = model.date
        self.birdID = model.bird.id
        self.comment = model.comment
        self.isFavorite = model.isFavorite
    }
}
