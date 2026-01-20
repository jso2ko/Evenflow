import SwiftUI

struct VisualDiagram: View {
    @Bindable var store: BreathStore
    
    var body: some View {
        ZStack {
            // Background
            Circle()
                .fill(
                    RadialGradient.centered(
                        colors: [
                            color.opacity(.light * scale),
                            color.opacity(.thin * scale),
                            .clear
                        ],
                        endRadius: .diagramBackgroundEndRadius
                    )
                )
                .equalDimensions(of: .diagramContainerSize)
                .blur(radius: .spacious)
            
            // Petals
            ZStack {
                OuterPetals(scale: scale, color: color)
                InnerPetals(scale: scale, color: color)
            }
            .movingScaleEffect(using: scale)
            .movingRotationEffect(using: scale)
            
            // Ring
            Circle()
                .strokeBorder(color.opacity(.regular), lineWidth: .micro)
                .equalDimensions(of: .diagramRingSize)
                .scaleEffect(scale)
            
            // Center
            Circle()
                .fill(
                    RadialGradient.centered(
                        colors: [
                            color.opacity(.semiDark),
                            color.opacity(.extraDark)
                        ],
                        endRadius: .diagramCenterEndRadius
                    )
                )
                .equalDimensions(of: .diagramCenterSize)
                .scaleEffect(scale)
                .shadow(color: color.opacity(.regular), radius: .spacious)
            
            // Nucleus
            Circle()
                .fill(
                    RadialGradient.centered(
                        colors: [.accent, color.opacity(.thick)],
                        endRadius: .diagramNucleusEndRadius
                    )
                )
                .equalDimensions(of: .diagramNucleusSize)
                .interiorScaleEffect(using: scale)
        }
        .animation(.glide, value: store.animationScale)
    }
    
    // Helpers
    private var scale: CGFloat { store.animationScale }
    private var color: Color { store.patternColor }
}
