import SwiftUI

extension View {
    // Alert
    func completionAlert(
        isPresented: Binding<Bool>, message: String
    ) -> some View {
        alert("Session Complete", isPresented: isPresented) {
            Button("OK", role: .cancel) {}
        } message: {
            Text(message)
        }
    }
    
    // Frame
    func equalDimensions(of size: CGFloat) -> some View {
        frame(width: size, height: size)
    }
    
    func sectionSpacerHeight() -> some View {
        frame(height: 50)
    }
    
    // Inset
    func safeAreaInsertion(edge: VerticalEdge) -> some View {
        safeAreaInset(edge: edge, spacing: 0) {
            Color.clear.frame(height: 0)
        }
    }
    
    // Rotation
    func movingRotationEffect(using scale: CGFloat) -> some View {
        rotationEffect(.degrees(scale * 20))
    }
    
    // Scale
    func movingScaleEffect(using scale: CGFloat) -> some View {
        scaleEffect(0.3 + (scale * 0.7))
    }
    
    func interiorScaleEffect(using scale: CGFloat) -> some View {
        scaleEffect(0.8 + (scale * 0.2))
    }
}
