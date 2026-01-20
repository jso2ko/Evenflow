import SwiftUI

struct PetalShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.width
        let height = rect.height
        
        // Bezier Curves
        path.move(to: CGPoint(x: width / 2, y: 0))
        
        // Right Curve
        path.addCurve(
            to: CGPoint(x: width / 2, y: height),
            control1: CGPoint(x: width, y: height * 0.3),
            control2: CGPoint(x: width * 0.8, y: height * 0.7)
        )
        
        // Left Curve
        path.addCurve(
            to: CGPoint(x: width / 2, y: 0),
            control1: CGPoint(x: width * 0.2, y: height * 0.7),
            control2: CGPoint(x: 0, y: height * 0.3)
        )
        
        return path
    }
}
