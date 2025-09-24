import SwiftUI

struct MyBirdDetailView: View {
    
    @Environment(\.dismiss) var dismiss
    @State var bird: OwnBird
    
    let saveAction: (OwnBird) -> Void
    let removeAction: (OwnBird) -> Void
    
    @State private var isLoading = false
    @State private var isShowAddView = false
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                birdInfo
            }
            .frame(maxHeight: .infinity, alignment: .top)
            
            if isLoading {
                RoundedRectangle(cornerRadius: 20)
                    .frame(width: 60, height: 60)
                    .foregroundStyle(.userGray.opacity(0.3))
                    .overlay {
                        ProgressView()
                    }
            }
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $isShowAddView) {
            AddOwnBirdView(bird: bird) { newBird in
                bird = newBird
                isShowAddView = false
            }
        }
    }
    
    private var navigation: some View {
        HStack(spacing: 12) {
            Button {
                isLoading.toggle()
                saveAction(bird)
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                    dismiss()
                }
            } label: {
                Image(systemName: "arrow.backward")
                    .font(.system(size: 30, weight: .regular))
                    .foregroundStyle(.userAquamarine)
            }
            
            HStack(spacing: 5) {
                Button {
                    isShowAddView.toggle()
                } label: {
                    Text("Edit")
                        .frame(height: 41)
                        .padding(.horizontal, 20)
                        .font(.raleway(with: 22, and: .regular))
                        .background(.userBlue)
                        .foregroundStyle(.white)
                        .cornerRadius(15)
                }
                
                Button {
                    isLoading = true 
                    removeAction(bird)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        dismiss()
                    }
                } label: {
                    Text("Delete")
                        .frame(height: 41)
                        .padding(.horizontal, 20)
                        .font(.raleway(with: 22, and: .regular))
                        .background(.red)
                        .foregroundStyle(.white)
                        .cornerRadius(15)
                }
            }
            .frame(maxWidth: .infinity, alignment: .trailing)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var birdInfo: some View {
        HStack {
            VStack(spacing: 26) {
                HStack {
                    if let image = bird.image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 126, height: 126)
                            .clipped()
                            .cornerRadius(300)
                            .overlay(alignment: .topTrailing) {
                                Circle()
                                    .frame(width: 30, height: 30)
                                    .foregroundStyle(bird.color)
                            }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                
                VStack {
                    Text(bird.breed)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 25, and: .semibold))
                        .foregroundStyle(.userAquamarine)
                    
                    Text(bird.mood)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .font(.raleway(with: 15, and: .medium))
                        .foregroundStyle(.userGray)
                }
                .frame(maxHeight: .infinity, alignment: .bottom)
            }
            
            VStack {
                Button {
                    bird.isFavorite.toggle()
                } label: {
                    Circle()
                        .frame(width: 60, height: 60)
                        .foregroundStyle(.userBlue)
                        .overlay {
                            Image(systemName: bird.isFavorite ? "heart.fill" : "heart")
                                .font(.system(size: 28, weight: .medium))
                                .foregroundStyle(.white)
                        }
                }
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .frame(height: 220)
        .padding(25)
        .background(.white)
        .cornerRadius(50)
        .padding(20)
    }
}

#Preview(body: {
    MyBirdDetailView(bird: OwnBird(isMock: true)) { _ in } removeAction: { _ in }
})
