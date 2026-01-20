import SwiftUI

struct MediaButton: View {
    let icon: String
    let gradientColors: [Color]
    let foregroundColor: Color
    let shadowColor: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            ZStack {
                // Background
                Circle()
                    .fill(LinearGradient.diagonal(colors: gradientColors))
                    .equalDimensions(of: .mediaButtonSize)
                    .shadow(
                        color: shadowColor.opacity(.extraLight),
                        radius: .compact,
                        y: .narrow
                    )
                
                // Icon
                Image(systemName: icon)
                    .font(.title)
                    .fontWeight(.semibold)
                    .foregroundStyle(foregroundColor)
            }
        }
        .buttonStyle(.plain)
    }
}
