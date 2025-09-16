import SwiftUI

struct AppRouteView: View {
    
    @State private var currentState: AppRouteState = .mood
    
    @State private var isShowTabBar = true
    
    init() {
        UITabBar.appearance().isHidden = true
    }
    
    @Namespace private var animation

    var body: some View {
        ZStack {
            TabView(selection: $currentState) {
                MoodView(isShowTabBar: $isShowTabBar)
                    .tag(AppRouteState.mood)
                StatisticView(isShowTabBar: $isShowTabBar)
                    .tag(AppRouteState.statistics)
                SettingsView(isShowTabBar: $isShowTabBar)
                    .tag(AppRouteState.settings)
            }
            
            if isShowTabBar {
                VStack {
                    ZStack {
                        Color.userLightBlue
                            .frame(height: 82)
                            .cornerRadius(45)
                            .padding(.horizontal, 20)
                        
                        HStack {
                            ForEach(AppRouteState.allCases) { state in
                                Button {
                                    withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                                        currentState = state
                                    }
                                } label: {
                                    HStack(spacing: 4) {
                                        Image(state.icon)
                                            .resizable()
                                            .scaledToFit()
                                            .frame(width: 42, height: 42)
                                            .foregroundStyle(currentState == state ? .userAquamarine : .userGray)
                                        
                                        if currentState == state {
                                            Text(state.title)
                                                .font(.raleway(with: 14, and: .semibold))
                                                .foregroundStyle(.userAquamarine)
                                                .fixedSize(horizontal: true, vertical: false)
                                                .transition(.opacity.combined(with: .scale))
                                        }
                                    }
                                    .padding(.horizontal, 8.5)
                                    .padding(.vertical, 8)
                                    .background(
                                        ZStack {
                                            if currentState == state {
                                                RoundedRectangle(cornerRadius: 27)
                                                    .fill(Color.userSuperlightBlue)
                                                    .matchedGeometryEffect(id: "TAB_BG", in: animation)
                                            }
                                        }
                                    )
                                }
                                
                                if state != .settings {
                                    Spacer()
                                }
                            }
                        }
                        .frame(height: 82)
                        .padding(.horizontal, 28)
                    }
                }
                .frame(maxHeight: .infinity, alignment: .bottom)
            }
        }
    }

}

#Preview {
    AppRouteView()
}
