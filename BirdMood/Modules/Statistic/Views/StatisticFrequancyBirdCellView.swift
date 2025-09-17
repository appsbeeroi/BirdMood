import SwiftUI

struct StatisticFrequancyBirdCellView: View {
    
    let bird: Bird
    let frequancy: Int
    let isSmallCell: Bool
    
    var body: some View {
        VStack(spacing: 0) {
            Circle()
                .frame(width: 41, height: 41)
                .foregroundStyle(bird.color)
                .overlay {
                    Image(bird.img)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 41, height: 41)
                }
            
            Text(bird.name)
                .font(.raleway(with: 14, and: .semibold))
                .foregroundStyle(.userAquamarine)
                .lineLimit(1)
            
            Text(frequancy.formatted())
                .font(.raleway(with: 24, and: .semibold))
                .foregroundStyle(.userAquamarine)
                .lineLimit(1)
        }
        .frame(width: isSmallCell ? 82 : 98)
        .padding(.vertical, isSmallCell ? 10 : 24)
        .cornerRadius(isSmallCell ? 38 : 45)
        .overlay {
            RoundedRectangle(cornerRadius: isSmallCell ? 38 : 45)
                .stroke(.userGray, lineWidth: 1)
        }
    }
}
