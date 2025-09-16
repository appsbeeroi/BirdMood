import SwiftUI

extension Font {
    static func raleway(with size: CGFloat, and weight: FontWeight) -> Font {
        .custom(weight.name, size: size)
    }
}
