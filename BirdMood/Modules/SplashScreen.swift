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
        .onAppear {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                withAnimation {
                    isMainEnable = true
                }
            }
        }
    }
}

#Preview {
    SplashScreen(isMainEnable: .constant(false))
}
