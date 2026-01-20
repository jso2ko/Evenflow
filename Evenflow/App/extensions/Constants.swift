import SwiftUI

extension Angle {
    // Angle
    static let counterclockwise: Angle = .degrees(-90)
}

extension Animation {
    // Animation
    static let flow: Animation = .easeInOut(duration: 0.3)
    static let select: Animation = .spring(duration: 0.35, bounce: 0.3)
    static let zoom: Animation = .easeOut(duration: 0.4)
    static let glide: Animation = .easeInOut(duration: 0.6)
    static let hover: Animation = .easeInOut(duration: 2.5)
}

extension CGFloat {
    // Button
    static let navButtonSize: CGFloat = 44
    static let presetButtonSize: CGFloat = 56
    static let mediaButtonSize: CGFloat = 72
    
    // Diagram
    static let diagramNucleusEndRadius: CGFloat = 15
    static let diagramNucleusSize: CGFloat = 30
    static let diagramCenterEndRadius: CGFloat = 50
    static let diagramCenterSize: CGFloat = 100
    static let diagramRingSize: CGFloat = 120
    static let diagramBackgroundEndRadius: CGFloat = 200
    static let diagramContainerSize: CGFloat = 400
}

extension Duration {
    // Duration
    static let animationTrigger: Duration = .milliseconds(16)
    static let refreshRate: Duration = .milliseconds(100)
    static let completionDelay: Duration = .milliseconds(300)
}

extension String {
    // Icon
    static let checkmarkIcon = "checkmark.circle".filled()
    static let chevronIcon = "chevron.left"
    static let pauseIcon = "pause"
    static let playIcon = "play".filled()
    static let sliderIcon = "slider.horizontal.3"
    static let stopIcon = "stop".filled()
    static let windIcon = "wind"
}

extension CGFloat {
    // Image
    static let levitatingImageOffset: CGFloat = -10
    static let levitatingImageSize: CGFloat = 160
}

extension Int {
    // Integer
    static let secondsPerMinute = 60
}

extension CGFloat {
    // Padding
    static let breathScreenPadding: CGFloat = 40
    
    // Petal
    static let innerPetalScaleMultiplier: CGFloat = 0.2
    static let outerPetalScaleMultiplier: CGFloat = 0.3
    static let innerPetalOffset: CGFloat = -80
    static let outerPetalOffset: CGFloat = -100
    static let petalRotationIncrement: CGFloat = 30
    static let petalRotationMultiplier: CGFloat = 60
    static let innerPetalWidth: CGFloat = 70
    static let outerPetalWidth: CGFloat = 80
    static let innerPetalHeight: CGFloat = 100
    static let outerPetalHeight: CGFloat = 120
}

extension Double {
    // Progress
    static let minProgress: Double = 0
    static let initialProgress = 0.01
    static let maxProgress: Double = 1
}

extension CGFloat {
    // Scale
    static let mediumScale: CGFloat = 0.5
    static let minScaleFactor: CGFloat = 0.8
    
    // Shape
    static let ringLineWidth: CGFloat = 10
    static let ringCircleSize: CGFloat = 300
    
    // Span
    static let micro: CGFloat = 2
    static let subtle: CGFloat = 4
    static let narrow: CGFloat = 8
    static let compact: CGFloat = 12
    static let moderate: CGFloat = 16
    static let spacious: CGFloat = 20
    static let expansive: CGFloat = 32
    static let vast: CGFloat = 40
    
    // Text
    static let instructionFontSize: CGFloat = 40
    static let countdownFontSize: CGFloat = 52
}

extension TimeInterval {
    // Time
    static let fiveMinutes = convertedSeconds(for: 5)
    static let tenMinutes = convertedSeconds(for: 10)
    static let fifteenMinutes = convertedSeconds(for: 15)
    static let twentyMinutes = convertedSeconds(for: 20)
}

extension Double {
    // Weight
    static let thin = 0.1
    static let extraLight = 0.2
    static let light = 0.3
    static let regular = 0.4
    static let medium = 0.5
    static let semiDark = 0.6
    static let dark = 0.7
    static let extraDark = 0.8
    static let thick = 0.9
}
