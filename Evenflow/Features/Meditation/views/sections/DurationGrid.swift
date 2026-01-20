import SwiftUI

struct DurationGrid: View {
    @Bindable var store: MeditationStore
    
    var body: some View {
        LazyVGrid(columns: columns, spacing: .compact) {
            ForEach(presetDurations, id: \.self) { duration in
                PresetButton(
                    duration: duration,
                    isSelected: store.selectedDuration == duration,
                    isDisabled: store.isTimerActive,
                    action: { store.select(duration) }
                )
            }
        }
    }
    
    // Helpers
    private let columns = Array(
        repeating: GridItem(.flexible(), spacing: .compact),
        count: 2
    )
    
    private let presetDurations: [TimeInterval] = [
        .fiveMinutes, .tenMinutes, .fifteenMinutes, .twentyMinutes
    ]
}
