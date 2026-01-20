import SwiftUI

struct InstructionText: View {
    @Bindable var store: BreathStore
    
    var body: some View {
        VStack(spacing: .compact) {
            if store.isActive {
                Text(store.instruction)
                    .font(.system(size: .instructionFontSize))
                    .fontWeight(.bold)
                    .foregroundStyle(store.patternColor)
                    .contentTransition(.opacity)
                
                Text(statusIndicator)
                    .font(.subheadline)
                    .fontWeight(.medium)
                    .foregroundStyle(.highlight.opacity(.semiDark))
            } else {
                Text("Ready to Begin")
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(.highlight.opacity(.thick))
            }
        }
        .fontDesign(.rounded)
    }
    
    // Helpers
    private var statusIndicator: String {
        "Cycle \(store.currentCycle + 1) of \(store.patternCycles)"
    }
}
