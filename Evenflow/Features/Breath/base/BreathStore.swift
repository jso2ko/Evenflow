import SwiftUI
import Observation

@MainActor
@Observable class BreathStore {
    private var breathingTask: Task<Void, Never>?
    
    private(set) var isActive = false
    private(set) var currentPhase: BreathingPhase = .inhale
    private(set) var selectedPattern = BreathingPattern.patterns[0]
    private(set) var phaseProgress: Double = .minProgress
    private(set) var currentCycle = 0
    
    var instruction: String { currentPhase.displayTitle }
    var patternName: String { selectedPattern.name }
    var patternColor: Color { selectedPattern.color }
    var patternCycles: Int { selectedPattern.cycles }
    
    var animationScale: CGFloat {
        currentPhase.calculateScale(using: phaseProgress)
    }
    
    private func toggleActivity() {
        isActive.toggle()
    }
    
    private func resetCycle() {
        currentCycle = 0
    }
    
    private func changePhase(to newPhase: BreathingPhase) {
        currentPhase = newPhase
    }
    
    private func changeProgress(to newValue: Double) {
        phaseProgress = newValue
    }
    
    private func runBreathingCycle() async {
        while !Task.isCancelled && currentCycle < patternCycles {
            await executePhase(.inhale, for: selectedPattern.inhaleDuration)
            guard !Task.isCancelled else { break }
            
            await executePhase(.hold, for: selectedPattern.holdDuration)
            guard !Task.isCancelled else { break }
            
            await executePhase(.exhale, for: selectedPattern.exhaleDuration)
            guard !Task.isCancelled else { break }
            
            currentCycle += 1
        }
        
        if !Task.isCancelled {
            AudioManager.shared.playSound(.completion)
            await completeSession()
        }
    }
    
    private func executePhase(
        _ phase: BreathingPhase, for duration: TimeInterval
    ) async {
        currentPhase = phase
        changeProgress(to: .minProgress)
        
        let startTime = Date()
        changeProgress(to: .initialProgress)
        try? await Task.sleep(for: .animationTrigger)
        
        while !Task.isCancelled && phaseProgress < .maxProgress {
            let elapsedTime = Date().timeIntervalSince(startTime)
            phaseProgress = min(1, elapsedTime / duration)
            try? await Task.sleep(for: .updateInterval)
        }
        
        changeProgress(to: .maxProgress)
        try? await Task.sleep(for: .animationTrigger)
    }
    
    private func resetIndicators() {
        changePhase(to: .inhale)
        resetCycle()
        changeProgress(to: .minProgress)
    }
    
    private func completeSession() async {
        toggleActivity()
        try? await Task.sleep(for: .completionDelay)
        resetIndicators()
    }
    
    func handleCurrentActivity() {
        if isActive {
            stopSimulation()
        }
    }
    
    func handleMediaPlayback() {
        if isActive {
            stopSimulation()
        } else {
            startSimulation()
        }
    }
    
    func select(_ pattern: BreathingPattern) {
        if isActive {
            stopSimulation()
            selectedPattern = pattern
            Task { @MainActor in
                try? await Task.sleep(for: .refreshRate)
                startSimulation()
            }
        } else {
            selectedPattern = pattern
            resetIndicators()
        }
    }
    
    func startSimulation() {
        toggleActivity()
        resetCycle()
        changePhase(to: .inhale)
        changeProgress(to: .minProgress)
        breathingTask = Task { @MainActor in
            await runBreathingCycle()
        }
    }
    
    func stopSimulation() {
        toggleActivity()
        breathingTask?.cancel()
        breathingTask = nil
        resetIndicators()
    }
}
