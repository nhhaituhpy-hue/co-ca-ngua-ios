import SwiftUI

@main
struct CoCaNguaApp: App {
    @StateObject private var settings = CNSettingsStore()
    @State private var activeMode: CNGameMode? = nil
    @Environment(\.scenePhase) private var scenePhase

    var body: some Scene {
        WindowGroup {
            ZStack {
                if let mode = activeMode {
                    CNGameView(mode: mode, settings: settings) {
                        CNSoundManager.shared.stopVoices()
                        withAnimation(.easeInOut(duration: 0.26)) { activeMode = nil }
                    }
                    .id(mode)
                    .transition(.opacity)
                } else {
                    CNMainMenuView(
                        settings: settings,
                        onStartGame: { chosen in
                            withAnimation(.easeInOut(duration: 0.26)) { activeMode = chosen }
                        },
                        onReturnToHub: nil
                    )
                    .transition(.opacity)
                }
            }
            .preferredColorScheme(.dark)
            .onAppear {
                HubFluteBGMPlayer.shared.setSuspendedForOAnQuan(false)
                HubFluteBGMPlayer.shared.setSceneActive(true)
            }
            .onChange(of: scenePhase) { phase in
                let isActive = (phase == .active)
                HubFluteBGMPlayer.shared.setSceneActive(isActive)
                CNSoundManager.shared.handleAppSceneActive(isActive)
            }
        }
    }
}
