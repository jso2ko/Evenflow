import SwiftUI

struct LevitatingImage: View {
    @State private var isAnimating = false
    
    var body: some View {
        Group {
            Image(.fox)
                .resizable()
                .scaledToFit()
                .equalDimensions(of: .levitatingImageSize)
                .offset(
                    y: isAnimating
                    ? .levitatingImageOffset
                    : abs(.levitatingImageOffset)
                )
                .animation(
                    .hover.repeatForever(autoreverses: true),
                    value: isAnimating
                )
        }
        .opacity(isAnimating ? 1 : 0)
        .scaleEffect(isAnimating ? 1 : .mediumScale)
        .animation(.zoom, value: isAnimating)
        .onAppear {
            AudioManager.shared.playSound(.energy)
            isAnimating.toggle()
        }
    }
}
