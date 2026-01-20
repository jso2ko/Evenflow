import SwiftUI

struct BreathScreen: View {
    @State private var store = BreathStore()
    @State private var isSheetVisible = false
    @State private var isAlertShowing = false
    
    let onNavigateBack: () -> Void
    
    var body: some View {
        ZStack {
            // Background
            LinearGradient.diagonal(
                colors: [.breathLeading, .breathTrailing]
            )
            .ignoresSafeArea()
            
            VStack {
                // Navigation
                NavigationBar(
                    store: store,
                    onBack: {
                        store.handleCurrentActivity()
                        onNavigateBack()
                    },
                    onSettings: {
                        isSheetVisible.toggle()
                    }
                )
                
                Spacer()
                
                // Diagram
                VisualDiagram(store: store)
                    .frame(maxHeight: .diagramContainerSize)
                
                Spacer()
                    .sectionSpacerHeight()
                
                // Instruction
                InstructionText(store: store)
                
                Spacer()
                
                // Playback
                MediaButton(
                    icon: store.isActive ? .stopIcon : .playIcon,
                    gradientColors: [
                        store.patternColor.opacity(.thick),
                        store.patternColor.opacity(.dark)
                    ],
                    foregroundColor: .accent,
                    shadowColor: store.patternColor,
                    action: { store.handleMediaPlayback() }
                )
                .padding(.bottom, .breathScreenPadding)
            }
            .safeAreaInsertion(edge: .top)
            .safeAreaInsertion(edge: .bottom)
        }
        .onAppear {
            AudioManager.shared.playSound(.chime)
        }
        .sheet(isPresented: $isSheetVisible) {
            // Sheet
            PatternSheet(store: store)
        }
        .completionAlert(
            isPresented: $isAlertShowing,
            message: AlertMessage.breath(cycles: store.patternCycles)
        )
        .onChange(of: store.currentCycle) { _, newValue in
            if newValue == store.patternCycles && !store.isActive {
                isAlertShowing.toggle()
            }
        }
    }
}
