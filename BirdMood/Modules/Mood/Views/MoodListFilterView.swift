import SwiftUI

struct MoodListFilterView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State var mood: Mood
    
    let saveAction: (Mood) -> Void
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            Color.userLightBlue
                .ignoresSafeArea()
            
            VStack(spacing: 16) {
                navigation
                birdInfo
                comment
                
                Spacer()
                
                doneButton
            }
            .padding(.vertical, 25)
            .padding(.horizontal, 20)
            .toolbar {
                HStack {
                    Button("Done") {
                        isFocused.toggle()
                    }
                }
                .frame(maxWidth: .infinity, alignment: .trailing)
            }
        }
    }
    
    private var navigation: some View {
        ZStack {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "multiply")
                        .font(.system(size: 18, weight: .bold))
                        .foregroundStyle(.userAquamarine)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("Filter")
                .font(.raleway(with: 35, and: .medium))
                .foregroundStyle(.userAquamarine)
        }
    }
    
    private var birdInfo: some View {
        HStack {
            VStack(spacing: 4) {
                Image(mood.bird.img)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 37, height: 44)
                
                VStack(spacing: 8) {
                    Text(mood.bird.name)
                        .font(.raleway(with: 18, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Text(mood.bird.mood)
                        .font(.raleway(with: 11, and: .medium))
                        .foregroundStyle(.userGray)
                        .multilineTextAlignment(.leading)
                }
            }
            .padding(13)
            .background(.white)
            .cornerRadius(38)
            .overlay(alignment: .topTrailing) {
                Image(.Images.Birds.checkmark)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 24, height: 24)
                    .padding(.top, 17)
                    .padding(.trailing, 9)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var comment: some View {
        VStack(spacing: 2) {
            Text("Comment")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 16, and: .regular))
                .foregroundStyle(.userGray)
            
            UserTextFieldView(text: $mood.comment, isFocused: $isFocused)
        }
    }
    
    private var doneButton: some View {
        Button {
            saveAction(mood)
        } label: {
            Text("Done")
                .frame(height: 65)
                .frame(maxWidth: .infinity)
                .foregroundStyle(.white)
                .background(.userBlue.opacity(mood.isLock ? 0.5 : 1))
                .cornerRadius(25)
        }
        .disabled(mood.isLock)
    }
}

