import SwiftUI

struct RingCircle: View {
    let progress: Double
    
    var body: some View {
        ZStack {
            // Background
            Circle()
                .stroke(
                    .highlight.opacity(.extraLight),
                    lineWidth: .ringLineWidth
                )
            
            // Progress
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    .progressRing,
                    style: StrokeStyle(
                        lineWidth: .ringLineWidth, lineCap: .round
                    )
                )
                .rotationEffect(.counterclockwise)
                .animation(.flow, value: progress)
                .shadow(
                    color: .progressRing.opacity(.extraLight),
                    radius: .narrow
                )
        }
    }
}
