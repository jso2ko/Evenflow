import SwiftUI

struct PatternSheet: View {
    @Environment(\.dismiss) private var dismiss
    @Bindable var store: BreathStore
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: .moderate) {
                    ForEach(BreathingPattern.patterns) { pattern in
                        SelectorCard(
                            pattern: pattern,
                            isSelected: selectedPattern.id == pattern.id,
                            action: {
                                store.select(pattern)
                                dismiss()
                            }
                        )
                    }
                }
                .padding()
            }
            .navigationTitle("Breathing Patterns")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                    .fontWeight(.semibold)
                }
            }
        }
        .presentationDetents([.large])
        .presentationDragIndicator(.visible)
    }
    
    // Helpers
    private var selectedPattern: BreathingPattern {
        store.selectedPattern
    }
}
