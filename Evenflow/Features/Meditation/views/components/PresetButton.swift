import SwiftUI

struct PresetButton: View {
    let duration: TimeInterval
    let isSelected: Bool
    let isDisabled: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(displayLabel)
                .font(.headline)
                .fontWeight(.semibold)
                .fontDesign(.rounded)
                .foregroundStyle(isSelected ? .buttonLabel : .highlight)
                .frame(maxWidth: .infinity)
                .frame(height: .presetButtonSize)
                .background {
                    RoundedRectangle.continuous(cornerRadius: .moderate)
                        .fill(
                            isSelected
                            ? LinearGradient.diagonal(
                                colors: [.accent, .highlight]
                            )
                            : LinearGradient.diagonal(
                                colors: [
                                    .highlight.opacity(.extraLight),
                                    .highlight.opacity(.thin)
                                ]
                            )
                        )
                }
                .overlay {
                    RoundedRectangle.continuous(cornerRadius: .moderate)
                        .strokeBorder(
                            isSelected
                            ? .highlight.opacity(.regular)
                            : .highlight.opacity(.extraLight)
                        )
                }
                .shadow(
                    color: isSelected
                    ? .highlight.opacity(.extraLight)
                    : .clear,
                    radius: isSelected ? .compact : 0,
                    y: isSelected ? .subtle : 0
                )
        }
        .buttonStyle(.plain)
        .disabled(isDisabled)
        .opacity(isDisabled ? .medium : 1)
        .animation(.select, value: isSelected)
    }
    
    // Helpers
    private var displayLabel: String {
        .format(duration, isPreset: true)
    }
}
