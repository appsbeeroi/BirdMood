import SwiftUI

struct SettingsView: View {
    
    @Binding var isShowTabBar: Bool
    
    var body: some View {
        ZStack {
            Image(.Images.background)
                .resizeImage()
            
            VStack {
                navigation
            }
            .frame(maxHeight: .infinity, alignment: .top)
        }
    }
    
    private var navigation: some View {
        HStack {
            Text("Settings")
                .font(.raleway(with: 35, and: .semibold))
                .foregroundStyle(.userAquamarine)
        }
        .padding(.top, 23)
        .padding(.horizontal, 20)
    }
}

#Preview {
    SettingsView(isShowTabBar: .constant(false))
}
