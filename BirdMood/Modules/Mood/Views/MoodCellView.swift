import SwiftUI

struct MoodCellView: View {
    
    let mood: Mood
    let action: () -> Void
    
    var body: some View {
        Button {
            action()
        } label: {
            HStack(spacing: 10) {
                image
                
                VStack(spacing: 12) {
                    Text(mood.date.formatted(.dateTime.year().month(.twoDigits).day()))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 14, and: .medium))
                        .foregroundStyle(.userGray)
                    
                    VStack(spacing: 4) {
                        Text(mood.bird.name)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 18, and: .semibold))
                            .foregroundStyle(.userAquamarine)
                        
                        Text(mood.bird.mood)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .font(.raleway(with: 11, and: .medium))
                            .foregroundStyle(.userGray)
                    }
                }
                
                Image(systemName: "chevron.forward")
                    .font(.system(size: 10, weight: .medium))
                    .foregroundStyle(.userGray)
            }
            .padding(13)
            .background(.white)
            .cornerRadius(32)
        }
    }
    
    private var image: some View {
        Circle()
            .frame(width: 52, height: 52)
            .foregroundStyle(mood.bird.color)
            .overlay {
                Image(mood.bird.img)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 54, height: 64)
            }
    }
}

#Preview {
    MoodCellView(mood: Mood(isMock: true)) {}
}
