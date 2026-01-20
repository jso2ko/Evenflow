import Foundation

enum BreathingPhase: String, CaseIterable {
    case inhale, hold, exhale
    
    var displayTitle: String {
        self.rawValue.capitalized
    }
    
    func calculateScale(using phaseProgress: Double) -> CGFloat {
        let minScale: CGFloat = 0.5
        let maxScale: CGFloat = 1
        let scaleRange = maxScale - minScale
        let phaseMultiplier = phaseProgress * scaleRange
        
        switch self {
        case .inhale:
            return minScale + phaseMultiplier
            
        case .hold:
            return maxScale
            
        case .exhale:
            return maxScale - phaseMultiplier
        }
    }
}
