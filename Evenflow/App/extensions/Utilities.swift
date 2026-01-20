import SwiftUI

extension Duration {
    // Duration
    static var updateInterval: Duration {
        let framesPerSecond: TimeInterval = 1 / 30
        let convertedMilliseconds = Int(framesPerSecond * 1000)
        return .milliseconds(convertedMilliseconds)
    }
}

extension String {
    // Icon
    func filled() -> String { "\(self).fill" }
    func circled() -> String { "\(self).circle" }
    
    static func arrowIcon(direction: String) -> String {
        "arrow.\(direction)".circled().filled()
    }
}

extension LinearGradient {
    // LinearGradient
    static func diagonal(colors: [Color]) -> LinearGradient {
        LinearGradient(
            colors: colors,
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
}

extension RadialGradient {
    // RadialGradient
    static func centered(
        colors: [Color], endRadius: CGFloat
    ) -> RadialGradient {
        RadialGradient(
            colors: colors,
            center: .center,
            startRadius: 0,
            endRadius: endRadius
        )
    }
}

extension RoundedRectangle {
    // RoundedRectangle
    static func continuous(cornerRadius: CGFloat) -> RoundedRectangle {
        RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
    }
}

extension String {
    // String
    static func format(_ time: TimeInterval, isPreset: Bool) -> String {
        let minutes = Int(time) / .secondsPerMinute
        let seconds = Int(time) % .secondsPerMinute
        
        if isPreset {
            return "\(minutes) min"
        } else {
            return String(format: "%d:%02d", minutes, seconds)
        }
    }
}

extension TimeInterval {
    // Time
    static func convertedSeconds(for totalMinutes: Int) -> TimeInterval {
        TimeInterval(totalMinutes * .secondsPerMinute)
    }
}
