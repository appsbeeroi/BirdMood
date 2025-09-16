import SwiftUI

final class StatisticViewModel: ObservableObject {
    
    @Published private(set) var birds: [Bird] = []
}

struct StatisticView: View {
    
    @StateObject private var viewModel = StatisticViewModel()
    
    @Binding var isShowTabBar: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
                
                if viewModel.birds.isEmpty {
                    stumb
                } else {
                    //
                }
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
    }
    
    private var navigation: some View {
        HStack {
            Text("Statistic")
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.raleway(with: 35, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
    
    private var stumb: some View {
        VStack(spacing: 10) {
            Image(.Images.MockBirds.image12)
                .resizable()
                .scaledToFit()
                .frame(width: 130, height: 115)
            
            Text("Statistics will appear\nwhen you start to note\nthe mood")
                .font(.raleway(with: 25, and: .semibold))
                .foregroundStyle(.userAquamarine)
                .multilineTextAlignment(.center)
        }
        .padding(20)
        .background(.white)
        .cornerRadius(50)
        .frame(maxHeight: .infinity)
        .padding(.bottom, 110)
    }
}

#Preview {
    StatisticView(isShowTabBar: .constant(false))
}

