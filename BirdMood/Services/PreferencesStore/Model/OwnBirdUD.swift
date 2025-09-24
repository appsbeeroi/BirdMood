import Foundation

struct OwnBirdUD: Codable {
    let id: UUID
    var imagePath: String?
    var breed: String
    var mood: String
    var color: String?
    var isFavorite: Bool
    
    init(from model: OwnBird, and imagePath: String) {
        self.id = model.id
        self.imagePath = imagePath
        self.breed = model.breed
        self.mood = model.mood
        self.color = model.color.toHex()
        self.isFavorite = model.isFavorite
    }
}
