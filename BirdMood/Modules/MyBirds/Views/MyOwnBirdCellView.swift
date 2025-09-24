import SwiftUI

struct MyOwnBirdCellView: View {
    
    let bird: OwnBird
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            VStack(spacing: 12) {
                if let image = bird.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 62, height: 62)
                        .clipped()
                        .cornerRadius(300)
                        .overlay(alignment: .topTrailing) {
                            Circle()
                                .frame(width: 17, height: 17)
                                .padding(3)
                                .foregroundStyle(bird.color)
                        }
                }
                
                VStack(spacing: 8) {
                    Text(bird.breed)
                        .font(.raleway(with: 18, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Text(bird.mood)
                        .font(.raleway(with: 11, and: .medium))
                        .foregroundStyle(.userGray)
                        .lineLimit(1)
                }
            }
            .frame(maxWidth: 113)
            .padding(.vertical, 20)
            .padding(.horizontal, 13)
            .background(.white)
            .cornerRadius(38)
        }
    }
}
