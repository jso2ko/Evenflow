import Foundation

enum TimerStatus: Equatable {
    case idle, running, paused
    
    var isIdle: Bool { self == .idle }
    var isRunning: Bool { self == .running }
    
    var isActive: Bool {
        isRunning || self == .paused
    }
}
