import SwiftUI

struct BreathingPattern: Identifiable, Equatable {
    let id = UUID()
    let name: String
    let description: String
    let color: Color
    let cycles: Int
    let inhaleDuration: TimeInterval
    let holdDuration: TimeInterval
    let exhaleDuration: TimeInterval
    
    static let patterns = [
        BreathingPattern(
            name: "Calm Focus",
            description: "Equal breathing for balance",
            color: .calmFocus,
            cycles: 8,
            inhaleDuration: 4,
            holdDuration: 4,
            exhaleDuration: 4
        ),
        
        BreathingPattern(
            name: "Deep Relaxation",
            description: "Extended exhale for tranquility",
            color: .deepRelaxation,
            cycles: 6,
            inhaleDuration: 4,
            holdDuration: 4,
            exhaleDuration: 8
        ),
        
        BreathingPattern(
            name: "Energy Boost",
            description: "Quick rhythm for vitality",
            color: .energyBoost,
            cycles: 10,
            inhaleDuration: 3,
            holdDuration: 2,
            exhaleDuration: 3
        ),
        
        BreathingPattern(
            name: "Mindful Presence",
            description: "Gentle pace for awareness",
            color: .mindfulPresence,
            cycles: 5,
            inhaleDuration: 5,
            holdDuration: 5,
            exhaleDuration: 6
        )
    ]
}
