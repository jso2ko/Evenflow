import SwiftUI

struct SelectorCard: View {
    let pattern: BreathingPattern
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: .compact) {
                HStack {
                    VStack(alignment: .leading, spacing: .subtle) {
                        // Name
                        Text(pattern.name)
                            .font(.title3)
                            .fontWeight(.bold)
                            .foregroundStyle(.primary)
                        
                        // Description
                        Text(pattern.description)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    }
                    .fontDesign(.rounded)
                    
                    Spacer()
                    
                    if isSelected {
                        // Checkmark
                        Image(systemName: .checkmarkIcon)
                            .font(.title2)
                            .foregroundStyle(pattern.color)
                    }
                }
                
                Divider()
                
                HStack(spacing: .moderate) {
                    // Info
                    InfoCapsule(
                        icon: .arrowIcon(direction: "up"),
                        value: pattern.inhaleDuration,
                        color: pattern.color
                    )
                    
                    InfoCapsule(
                        icon: .pauseIcon.circled().filled(),
                        value: pattern.holdDuration,
                        color: pattern.color
                    )
                    
                    InfoCapsule(
                        icon: .arrowIcon(direction: "down"),
                        value: pattern.exhaleDuration,
                        color: pattern.color
                    )
                    
                    Spacer()
                    
                    // Cycles
                    Text("\(pattern.cycles) cycles")
                        .font(.footnote)
                        .fontWeight(.medium)
                        .fontDesign(.rounded)
                        .foregroundStyle(.secondary)
                }
            }
            .padding(.spacious)
            .background {
                RoundedRectangle.continuous(cornerRadius: .spacious)
                    .fill(.ultraThinMaterial)
                    .overlay {
                        RoundedRectangle.continuous(cornerRadius: .spacious)
                            .strokeBorder(
                                isSelected
                                ? pattern.color.opacity(.medium)
                                : .clear,
                                lineWidth: .micro
                            )
                    }
            }
            .shadow(
                color: isSelected
                ? pattern.color.opacity(.extraLight)
                : .black.opacity(.thin),
                radius: isSelected ? .compact : .subtle,
                y: .micro
            )
        }
        .buttonStyle(.plain)
    }
}
