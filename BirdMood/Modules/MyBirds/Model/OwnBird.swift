import SwiftUI

struct OwnBird: Identifiable, Equatable {
    let id: UUID
    var image: UIImage?
    var breed: String
    var mood: String
    var color: Color = .clear
    var isFavorite: Bool
    
    var isLock: Bool {
        image == nil || breed == "" || mood == ""
    }
    
    init(isMock: Bool) {
        self.id = UUID()
        self.breed = isMock ? "Mock" : ""
        self.mood = isMock ? "Mock" : ""
        self.color = isMock ? .red : .clear
        self.isFavorite = false 
    }
    
    init(from ud: OwnBirdUD, and image: UIImage) {
        self.id = ud.id
        self.image = image
        self.breed = ud.breed
        self.mood = ud.mood
        self.color = Color(hex: ud.color ?? "")
        self.isFavorite = ud.isFavorite
    }
}
