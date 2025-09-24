import SwiftUI

struct SettingsView: View {
    
    @AppStorage("isNotificationSetup") var isNotificationSetup = false
    
    @Binding var isShowTabBar: Bool
    
    @State private var selectedModel: SettingsModel?
    @State private var isNotificationEnable = false
    @State private var isShowNotificationAlert = false
    @State private var isShowMyBirds = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                Image(.Images.background)
                    .resizeImage()
                
                VStack {
                    navigation
                    cells
                }
                .frame(maxHeight: .infinity, alignment: .top)
                
                if let selectedModel,
                   let url = URL(string: selectedModel.urlString) {
                    WebView(url: url) {
                        self.selectedModel = nil
                        self.isShowTabBar = true
                    }
                    .ignoresSafeArea(edges: [.bottom])
                }
            }
            .navigationDestination(isPresented: $isShowMyBirds) {
                MyBirdsView()
            }
            .onAppear {
                isShowTabBar = true
            }
            .onChange(of: isNotificationEnable) { isEnable in
                if isEnable {
                    Task {
                        switch await NotificationCenterService.shared.permissionStatus {
                            case .authorized:
                                isNotificationSetup = isEnable
                            case .denied:
                                isShowNotificationAlert = true
                            case .notDetermined:
                                await NotificationCenterService.shared.requestPermission()
                        }
                    }
                } else {
                    isNotificationSetup = false
                }
            }
            .alert("Notification permission wasn't allowed", isPresented: $isShowNotificationAlert) {
                Button("Yes") {
                    openSettings()
                }
                
                Button("No") {
                    isNotificationEnable = false
                }
            } message: {
                Text("Open app settings?")
            }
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
    
    private var cells: some View {
        VStack(spacing: 0) {
            ForEach(SettingsModel.allCases) { model in
                SettingsCellView(cellType: model, notificationsEnabled: $isNotificationEnable) {
                    switch model {
                        case .myBirds:
                            isShowTabBar = false
                            isShowMyBirds.toggle()
                        case .privacy, .aboutDeveloper:
                            isShowTabBar = false
                            selectedModel = model
                        default:
                            return
                    }
                }
            }
        }
        .cornerRadius(18)
        .padding(.horizontal, 20)
    }
    
    private func openSettings() {
        guard let settingsURL = URL(string: UIApplication.openSettingsURLString) else { return }
        if UIApplication.shared.canOpenURL(settingsURL) {
            UIApplication.shared.open(settingsURL)
        }
    }
}

#Preview {
    SettingsView(isShowTabBar: .constant(false))
}

import SwiftUI

struct SettingsCellView: View {
    
    let cellType: SettingsModel
    
    @Binding var notificationsEnabled: Bool
    
    let onTap: () -> Void
    
    
    var body: some View {
        Button {
            onTap()
        } label: {
            HStack {
                Text(cellType.title)
                    .font(.system(size: 20, weight: .medium))
                    .foregroundStyle(.userAquamarine)
                    .frame(maxWidth: .infinity, alignment: .leading)
                
                accessoryView
            }
            .frame(height: 60)
            .padding(.horizontal, 23)
            .background(.white)
        }
    }
    
    @ViewBuilder
    private var accessoryView: some View {
        if cellType == .notification {
            Toggle("", isOn: $notificationsEnabled)
                .tint(.userYellow)
                .labelsHidden()
        } else {
            Image(systemName: "chevron.right")
                .font(.system(size: 20, weight: .medium))
                .foregroundStyle(.userGray)
        }
    }
}
