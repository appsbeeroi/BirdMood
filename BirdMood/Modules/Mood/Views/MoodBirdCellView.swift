import SwiftUI

struct MoodBirdCellView: View {
    
    let bird: Bird
    
    @Binding var selectedBird: Bird?
    @Binding var isShowFilterView: Bool
    
    var body: some View {
        Button {
            selectedBird = bird
            
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isShowFilterView = true
            }
        } label: {
            VStack(spacing: 4) {
                Circle()
                    .frame(width: 52, height: 52)
                    .foregroundStyle(bird.color)
                    .overlay {
                        Image(bird.img)
                            .resizable()
                            .scaledToFit()
                            .frame(width: 54, height: 64)
                    }
                
                VStack(spacing: 8) {
                    Text(bird.name)
                        .font(.raleway(with: 18, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Text(bird.mood)
                        .font(.raleway(with: 11, and: .medium))
                        .foregroundStyle(.userGray)
                        .multilineTextAlignment(.leading)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(13)
            .background(.white)
            .cornerRadius(38)
            .overlay {
                if selectedBird == bird {
                    RoundedRectangle(cornerRadius: 38)
                        .stroke(.userBlue, lineWidth: 3)
                }
            }
            .overlay(alignment: .topTrailing) {
                if selectedBird == bird {
                    Image(.Images.Birds.checkmark)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 24, height: 24)
                        .padding(.top, 15)
                        .padding(.trailing, 6)
                }
            }
        }
    }
}
