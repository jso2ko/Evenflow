import SwiftUI

struct NavigationBar: View {
    @Bindable var store: BreathStore
    let onBack: () -> Void
    let onSettings: () -> Void
    
    var body: some View {
        HStack(spacing: .compact) {
            // Back
            NavButton(
                icon: .chevronIcon,
                action: onBack
            )
            
            Spacer(minLength: .narrow)
            
            // Title
            Text(store.patternName)
                .font(.headline)
                .fontWeight(.semibold)
                .fontDesign(.rounded)
                .foregroundStyle(.highlight)
                .lineLimit(1)
                .minimumScaleFactor(.minScaleFactor)
            
            Spacer(minLength: .narrow)
            
            // Settings
            NavButton(
                icon: .sliderIcon,
                action: onSettings
            )
        }
        .padding(.horizontal, .moderate)
        .padding(.vertical, .compact)
    }
}
