import SwiftUI

struct Bird: Identifiable, Equatable, Hashable {
    let id: Int
    let name: String
    let mood: String
    let img: ImageResource
    let color: Color
    let value: Int
}

extension Bird {
    static var sampleData: [Bird] {
        return [
            Bird(id: 0,
                 name: "Eagle",
                 mood: "confidence, strength",
                 img: .Images.Birds.img1,
                 color: Color(hex: "#FF8C00"),
                 value: 3),
            Bird(id: 1,
                 name: "Swift",
                 mood: "anger, determination",
                 img: .Images.Birds.img2,
                 color: Color(hex: "#FF0000"),
                 value: -1),
            Bird(id: 2,
                 name: "Sparrow",
                 mood: "lightness, fussiness",
                 img: .Images.Birds.img3,
                 color: Color(hex: "#FFE4B5"),
                 value: 1),
            Bird(id: 3,
                 name: "Owl",
                 mood: "tiredness, wisdom",
                 img: .Images.Birds.img4,
                 color: Color(hex: "#1E90FF"),
                 value: -1),
            Bird(id: 4,
                 name: "Dove",
                 mood: "calmness, harmony",
                 img: .Images.Birds.img5,
                 color: Color(hex: "#00CED1"),
                 value: 2),
            Bird(id: 5,
                 name: "Tit",
                 mood: "joy, playfulness",
                 img: .Images.Birds.img6,
                 color: Color(hex: "#FFFF00"),
                 value: 3),
            Bird(id: 6,
                 name: "Crow",
                 mood: "anxiety, gloom",
                 img: .Images.Birds.img7,
                 color: Color(hex: "#4B0082"),
                 value: -2),
            Bird(id: 7,
                 name: "Crane",
                 mood: "dreaminess, inspiration",
                 img: .Images.Birds.img8,
                 color: Color(hex: "#FF69B4"),
                 value: 2),
            Bird(id: 8,
                 name: "Parrot",
                 mood: "talkativeness, openness",
                 img: .Images.Birds.img9,
                 color: Color(hex: "#00FF00"),
                 value: 1),
            Bird(id: 9,
                 name: "Flamingo",
                 mood: "romance, tenderness",
                 img: .Images.Birds.img10,
                 color: Color(hex: "#FF1493"),
                 value: 2)
        ]
    }
}

enum NetworkError: Error {
    case invalidURL
    case noData
    case invalidResponse
}
