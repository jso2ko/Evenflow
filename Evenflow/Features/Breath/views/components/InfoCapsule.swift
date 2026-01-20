import SwiftUI

struct InfoCapsule: View {
    let icon: String
    let value: TimeInterval
    let color: Color
    
    var body: some View {
        HStack(spacing: .subtle) {
            // Icon
            Image(systemName: icon)
                .font(.caption)
                .foregroundStyle(color)
            
            // Label
            Text("\(Int(value))s")
                .font(.footnote)
                .fontWeight(.medium)
                .fontDesign(.rounded)
                .foregroundStyle(.primary)
        }
        .padding(.horizontal, .compact)
        .padding(.vertical, .narrow)
        .background {
            Capsule()
                .fill(color.opacity(.extraLight))
        }
    }
}
