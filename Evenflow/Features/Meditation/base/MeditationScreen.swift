import SwiftUI

struct MeditationScreen: View {
    @State private var store = MeditationStore()
    @State private var isAlertShowing = false
    
    let onNavigateToBreath: () -> Void
    
    var body: some View {
        GeometryReader { geometry in
            let topSpacing = geometry.safeAreaInsets.top + 35
            let bottomPadding = max(geometry.safeAreaInsets.bottom + 45, 65)
            
            ZStack {
                // Background
                LinearGradient.diagonal(
                    colors: [.meditationLeading, .meditationTrailing]
                )
                .ignoresSafeArea()
                
                VStack {
                    Spacer()
                        .frame(height: topSpacing)
                    
                    // Timer
                    TimerDisplay(store: store)
                    
                    Spacer()
                        .sectionSpacerHeight()
                    
                    // Duration
                    DurationGrid(store: store)
                        .padding(.horizontal, .expansive)
                    
                    Spacer()
                        .sectionSpacerHeight()
                    
                    // Controls
                    ControlsRow(
                        store: store,
                        onTerminate: {
                            store.isTimerActive
                            ? store.stopCountdown()
                            : onNavigateToBreath()
                        }
                    )
                    .padding(.bottom, bottomPadding)
                }
            }
        }
        .completionAlert(
            isPresented: $isAlertShowing,
            message: AlertMessage.meditation
        )
        .onChange(of: store.progress) { _, newValue in
            if newValue == .maxProgress && store.isTimerIdle {
                isAlertShowing.toggle()
            }
        }
    }
}
