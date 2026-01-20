import SwiftUI

struct ControlsRow: View {
    @Bindable var store: MeditationStore
    let onTerminate: () -> Void
    
    var body: some View {
        HStack(spacing: .vast) {
            // Primary
            MediaButton(
                icon: primaryIcon,
                gradientColors: [.accent, .highlight],
                foregroundColor: .buttonLabel,
                shadowColor: .highlight,
                action: {
                    store.isTimerRunning
                    ? store.pauseCountdown()
                    : store.startCountdown()
                }
            )
            
            // Secondary
            MediaButton(
                icon: secondaryIcon,
                gradientColors: [
                    .highlight.opacity(.extraLight),
                    .highlight.opacity(.thin)
                ],
                foregroundColor: .highlight,
                shadowColor: .highlight,
                action: onTerminate
            )
        }
    }
    
    // Helpers
    private var primaryIcon: String {
        store.isTimerRunning ? .pauseIcon.filled() : .playIcon
    }
    
    private var secondaryIcon: String {
        store.isTimerActive ? .stopIcon : .windIcon
    }
}
