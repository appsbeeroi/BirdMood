import SwiftUI

struct MyBirdsView: View {
    
    @Environment(\.dismiss) var dismiss
    
    @StateObject private var viewModel = MyBirdsViewModel()
    
    @State private var selectedBird: OwnBird?
    
    @State private var isShowDetailView = false
    @State private var isShowAddView = false
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                
                if viewModel.birds.isEmpty {
                    stumb
                } else {
                    birds
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
            .animation(.smooth, value: viewModel.birds)
        }
        .navigationBarBackButtonHidden()
        .navigationDestination(isPresented: $isShowAddView) {
            AddOwnBirdView(bird: selectedBird ?? OwnBird(isMock: false)) { newBird in
                viewModel.save(newBird)
            }
        }
        .navigationDestination(isPresented: $isShowDetailView) {
            MyBirdDetailView(bird: selectedBird ?? OwnBird(isMock: false)) { bird in
                viewModel.save(bird)
            } removeAction: { bird in
                viewModel.remove(bird)
            }
        }
        .onAppear {
            viewModel.loadBirds()
            selectedBird = nil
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
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            
            Text("My birds")
                .frame(maxWidth: .infinity)
                .font(.raleway(with: 40, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var stumb: some View {
        VStack(spacing: 24) {
            Image(.Images.MockBirds.image121)
                .resizable()
                .scaledToFit()
                .frame(width: 182, height: 164)
            
            VStack(spacing: 0) {
                Text("Still empty...")
                    .font(.raleway(with: 30, and: .semibold))
                    .foregroundStyle(.userAquamarine)
                
                Text("For now, add the\nbirds closest to you")
                    .font(.raleway(with: 18, and: .semibold))
                    .foregroundStyle(.userGray)
                    .multilineTextAlignment(.center)
            }
            
            addButton
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(.white)
        .cornerRadius(50)
        .padding(20)
        .frame(maxHeight: .infinity)
    }
    
    private var addButton: some View {
        Button {
            isShowAddView.toggle()
        } label: {
            Text("Add bird")
                .frame(height: 65)
                .frame(maxWidth: .infinity)
                .font(.raleway(with: 22, and: .regular))
                .background(.userBlue)
                .foregroundStyle(.white)
                .cornerRadius(25)
        }
    }
    
    private var birds: some View {
        ScrollView(showsIndicators: false) {
            VStack(spacing: 24) {
                LazyVGrid(columns: Array(repeating: GridItem(), count: 3), spacing: 5) {
                    ForEach(viewModel.birds) { bird in
                        MyOwnBirdCellView(bird: bird) {
                            selectedBird = bird
                            isShowDetailView.toggle()
                        }
                    }
                }
                
                addButton
            }
            .padding(.top, 30)
            .padding(.horizontal, 20)
        }
    }
}

#Preview {
    MyBirdsView()
}

