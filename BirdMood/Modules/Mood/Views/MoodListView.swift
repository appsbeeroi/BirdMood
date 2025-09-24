import SwiftUI

struct MoodListView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @State var mood: Mood?
    
    let saveAction: (Mood) -> Void
    
    @State private var selectedBird: Bird?

    @State private var isShowFilterView = false
    @State private var isShowCompleteView = false
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack(spacing: 28) {
                backButton
                
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 28) {
                        title
                        birds
                    }
                    .frame(maxHeight: .infinity, alignment: .top)
                    .padding(.top, 27)
                }
            }
            .padding(.horizontal, 20)
            .disabled(isShowFilterView)
            
            if isShowCompleteView {
                ZStack {
                    Color.black
                        .ignoresSafeArea()
                        .opacity(0.3)
                    
                    completeView
                }
            }
        }
        .navigationBarBackButtonHidden()
        .disabled(isShowFilterView)
        .animation(.smooth, value: isShowCompleteView)
        .onAppear {
            if let bird = mood?.bird {
                selectedBird = bird
            }
        }
        .onChange(of: selectedBird) { bird in
            guard let bird else { return }
            mood?.bird = bird
        }
        .sheet(isPresented: $isShowFilterView) {
            MoodListFilterView(mood: mood ?? Mood(isMock: false, bird: selectedBird)) { mood in
                self.mood = mood
                
                isShowFilterView = false
                
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    isShowCompleteView.toggle()
                }
            }
            .presentationDetents([UIScreen.isSE ? .large : .medium])
            .onDisappear {
                if mood == nil {
                    selectedBird = nil
                }
            }
        }
    }
    
    private var backButton: some View {
        HStack {
            Button {
                dismiss()
            } label: {
                Image(systemName: "arrow.backward")
                    .font(.system(size: 30, weight: .regular))
                    .foregroundStyle(.userAquamarine)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    
    private var title: some View {
        Text("Choose a mood")
            .font(.raleway(with: 45, and: .semibold))
            .foregroundStyle(.userAquamarine)
    }
    
    private var birds: some View {
        LazyVGrid(columns: Array(repeating: GridItem(spacing: 5), count: 3), spacing: 5) {
            ForEach(Bird.sampleData) { bird in
                MoodBirdCellView(bird: bird, selectedBird: $selectedBird, isShowFilterView: $isShowFilterView)
            }
        }
    }
    
    var completeView: some View {
        VStack(spacing: 12) {
            ZStack {
                Text("Mood\nadded!")
                    .frame(maxWidth: .infinity)
                    .font(.raleway(with: 45, and: .bold))
                    .foregroundStyle(.userAquamarine)
                    .multilineTextAlignment(.center)
                    .overlay(alignment: .topTrailing) {
                        Button {
                            isShowCompleteView = false
                            
                            if let mood {
                                saveAction(mood)
                            }
                        } label: {
                            Image(systemName: "multiply.circle.fill")
                                .font(.system(size: 35, weight: .medium))
                                .foregroundStyle(.userGray)
                        }
                    }
            }
            
            Image(.Images.Birds.checkmark)
                .resizable()
                .scaledToFit()
                .frame(width: 98, height: 98)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 28)
        .padding(.horizontal, 20)
        .background(.white)
        .cornerRadius(50)
        .padding(.horizontal, 20)
    }
}

#Preview {
    MoodListView(mood: Mood(isMock: true)) { _ in }
}

