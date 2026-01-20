import SwiftUI
import Observation

@MainActor
@Observable class MeditationStore {
    private var timerTask: Task<Void, Never>?
    
    private(set) var currentStatus: TimerStatus = .idle
    private(set) var remainingTime: TimeInterval = .tenMinutes
    private(set) var selectedDuration: TimeInterval = .tenMinutes
    private(set) var progress: Double = .minProgress
    
    var isTimerIdle: Bool { currentStatus.isIdle }
    var isTimerRunning: Bool { currentStatus.isRunning }
    var isTimerActive: Bool { currentStatus.isActive }
    
    var countdown: String {
        .format(remainingTime, isPreset: false)
    }
    
    private func setDefaultTime() {
        remainingTime = selectedDuration
    }
    
    private func changeStatus(to newStatus: TimerStatus) {
        currentStatus = newStatus
    }
    
    private func changeProgress(to newValue: Double) {
        progress = newValue
    }
    
    private func cancelTimerTask() {
        timerTask?.cancel()
        timerTask = nil
    }
    
    private func runTimerTask() async {
        let startTime = Date()
        let initialRemainingTime = remainingTime
        
        while !Task.isCancelled && remainingTime > 0 {
            let elapsedTime = Date().timeIntervalSince(startTime)
            remainingTime = max(0, initialRemainingTime - elapsedTime)
            progress = .maxProgress - (remainingTime / selectedDuration)
            
            if remainingTime == 0 {
                AudioManager.shared.playSound(.completion)
                await completeSession()
                break
            }
            
            try? await Task.sleep(for: .updateInterval)
        }
    }
    
    private func completeSession() async {
        changeStatus(to: .idle)
        setDefaultTime()
        changeProgress(to: .maxProgress)
    }
    
    func select(_ duration: TimeInterval) {
        selectedDuration = duration
        remainingTime = duration
        changeProgress(to: .minProgress)
    }
    
    func startCountdown() {
        if currentStatus.isIdle {
            setDefaultTime()
            changeProgress(to: .minProgress)
        }
        
        changeStatus(to: .running)
        timerTask = Task { @MainActor in
            await runTimerTask()
        }
    }
    
    func pauseCountdown() {
        changeStatus(to: .paused)
        cancelTimerTask()
    }
    
    func stopCountdown() {
        changeStatus(to: .idle)
        cancelTimerTask()
        setDefaultTime()
        changeProgress(to: .minProgress)
    }
}
