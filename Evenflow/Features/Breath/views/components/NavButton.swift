import SwiftUI

struct NavButton: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.headline)
                .fontWeight(.semibold)
                .foregroundStyle(.highlight)
                .equalDimensions(of: .navButtonSize)
                .background {
                    Circle()
                        .fill(.highlight.opacity(.extraLight))
                }
        }
        .buttonStyle(.plain)
    }
}
