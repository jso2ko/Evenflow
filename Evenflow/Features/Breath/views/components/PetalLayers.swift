import SwiftUI

struct OuterPetals: View {
    let scale: CGFloat
    let color: Color
    
    var body: some View {
        ForEach(0..<6, id: \.self) { index in
            PetalShape()
                .fill(
                    LinearGradient(
                        colors: [
                            color.opacity(.regular),
                            color.opacity(.extraLight)
                        ],
                        startPoint: .center,
                        endPoint: .bottom
                    )
                )
                .frame(width: .outerPetalWidth, height: .outerPetalHeight)
                .offset(y: .outerPetalOffset)
                .rotationEffect(
                    .degrees(Double(index) * .petalRotationMultiplier)
                )
                .opacity(.dark + (scale * .outerPetalScaleMultiplier))
        }
    }
}

struct InnerPetals: View {
    let scale: CGFloat
    let color: Color
    
    var body: some View {
        ForEach(0..<6, id: \.self) { index in
            PetalShape()
                .fill(
                    LinearGradient(
                        colors: [
                            color.opacity(.medium),
                            color.opacity(.light)
                        ],
                        startPoint: .center,
                        endPoint: .bottom
                    )
                )
                .frame(width: .innerPetalWidth, height: .innerPetalHeight)
                .offset(y: .innerPetalOffset)
                .rotationEffect(
                    .degrees(
                        Double(index)
                        * .petalRotationMultiplier
                        + .petalRotationIncrement
                    )
                )
                .opacity(.extraDark + (scale * .innerPetalScaleMultiplier))
        }
    }
}
