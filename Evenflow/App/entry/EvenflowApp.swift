import SwiftUI

@main
struct EvenflowApp: App {
    @State private var currentScreen: Screen = .meditation
    private enum Screen { case meditation, breath }
    
    var body: some Scene {
        WindowGroup {
            ZStack {
                switch currentScreen {
                case .meditation:
                    MeditationScreen {
                        withAnimation(.flow) {
                            currentScreen = .breath
                        }
                    }
                    .transition(.opacity)
                    
                case .breath:
                    BreathScreen {
                        withAnimation(.flow) {
                            currentScreen = .meditation
                        }
                    }
                    .transition(.opacity)
                }
            }
        }
    }
}
