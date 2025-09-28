import SwiftUI

struct SplashScreen: View {
    
    @Binding var isMainEnable: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            Text("MyBird\nJournal")
                .font(.raleway(with: 80, and: .bold))
                .foregroundStyle(.userAquamarine)
                .multilineTextAlignment(.center)
            
            VStack {
                ProgressView()
            }
            .frame(maxHeight: .infinity, alignment: .bottom)
            .padding(.bottom, 200)
        }
        .onReceive(NotificationCenter.default.publisher(for: .splashTransition)) { _ in
            withAnimation {
                isMainEnable = true
            }
        }
        
    }
}

#Preview {
    SplashScreen(isMainEnable: .constant(false))
}
