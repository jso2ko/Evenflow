import SwiftUI

struct TimerDisplay: View {
    @Bindable var store: MeditationStore
    
    var body: some View {
        ZStack {
            // Progress
            RingCircle(progress: store.progress)
                .equalDimensions(of: .ringCircleSize)
            
            VStack(spacing: .spacious) {
                // Image
                LevitatingImage()
                
                // Countdown
                Text(store.countdown)
                    .font(.system(size: .countdownFontSize))
                    .fontWeight(.bold)
                    .fontDesign(.rounded)
                    .foregroundStyle(.accent)
                    .monospacedDigit()
            }
        }
    }
}
