import SwiftUI

struct AddOwnBirdView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State var bird: OwnBird
    
    let saveAction: (OwnBird) -> Void
    
    @State private var isLoading = false
    @State private var isShowImagePicker = false
    @State private var isShowColorPicker = false
    
    @FocusState var isFocused: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack(spacing: 16) {
                navigation
                
                VStack(spacing: 24) {
                    image
                    breedSection
                    moodSection
                    colorSection
                }
                .padding(.horizontal, 20)
                .toolbar {
                    ToolbarItem(placement: .keyboard) {
                        HStack {
                            Button("Done") {
                                isFocused = false
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .trailing)
                    }
                }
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
        .sheet(isPresented: $isShowImagePicker) {
            ImagePicker(selectedImage: $bird.image)
        }
    }
    
    private var navigation: some View {
        ZStack {
            HStack(spacing: 12) {
                Button {
                   dismiss()
                } label: {
                    Image(systemName: "arrow.backward")
                        .font(.system(size: 30, weight: .regular))
                        .foregroundStyle(.userAquamarine)
                }
                
                Spacer()
                
                Button("Save") {
                    isLoading = true
                    saveAction(bird)
                    
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                        dismiss()
                    }
                }
                .font(.raleway(with: 22, and: .medium))
                .foregroundStyle(.userBlue.opacity(bird.isLock ? 0.5 : 1))
            }
            .disabled(bird.isLock)
            
            Text("Add bird")
                .frame(maxWidth: .infinity)
                .font(.raleway(with: 40, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var image: some View {
        Button {
            isShowImagePicker.toggle()
        } label: {
            ZStack {
                if let imageData = bird.image {
                    Image(uiImage: imageData)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 160, height: 160)
                        .clipped()
                        .cornerRadius(30)
                } else {
                    RoundedRectangle(cornerRadius: 30)
                        .frame(width: 160, height: 160)
                        .foregroundStyle(.white)
                }
                
                Image(systemName: "photo.badge.plus")
                    .font(.system(size: 50, weight: .medium))
                    .foregroundStyle(.userGray)
            }
        }
    }
    
    private var breedSection: some View {
        VStack (spacing: 2) {
            Text("Breed")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 16, and: .regular))
                .foregroundStyle(.userGray)
            
            UserTextFieldView(text: $bird.breed, isFocused: $isFocused)
        }
    }
    
    private var moodSection: some View {
        VStack (spacing: 2) {
            Text("Mood")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 16, and: .regular))
                .foregroundStyle(.userGray)
            
            UserTextFieldView(text: $bird.mood, isFocused: $isFocused)
        }
    }
    
    private var colorSection: some View {
        VStack (spacing: 2) {
            Text("Color")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 16, and: .regular))
                .foregroundStyle(.userGray)
            
            HStack(spacing: 8) {
                Image(systemName: "paintpalette.fill")
                    .font(.system(size: 18, weight: .regular))
                    .foregroundStyle(.userBlue)
                
                ZStack {
                    if bird.color != .clear {
                        Text(bird.color.toHex() ?? "")
                            .font(.system(size: 22, weight: .regular))
                            .foregroundStyle(.userAquamarine)
                    } else {
                        Text("Choose color")
                            .font(.raleway(with: 22, and: .regular))
                            .foregroundStyle(.userGray.opacity(0.5))
                    }
                }
                
                Spacer()
                
                ColorPicker("", selection: $bird.color)
                    .labelsHidden()
            }
            .frame(height: 65)
            .padding(.horizontal, 20)
            .background(.white)
            .cornerRadius(20)
        }
    }
}

#Preview {
    AddOwnBirdView(bird: OwnBird(isMock: true)) { _ in}
}
