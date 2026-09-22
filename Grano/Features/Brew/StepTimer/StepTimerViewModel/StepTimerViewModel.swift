//
//  StepTimerViewModel.swift
//  Grano
//
//  Created by Luísa Simões on 15/09/26.
//

import SwiftUI

@Observable
final class StepTimerViewModel {

    let steps: [Step]

    private(set) var currentIndex: Int = 0
    private(set) var remainingTime: Int
    private(set) var isRunning: Bool = false
    private(set) var isFinished: Bool = false

    private var timer: Timer?

    var currentStep: Step {
        steps[currentIndex]
    }

    /// Progresso (0 a 1) dentro da etapa atual, para uma barra/anel de progresso
    var progress: Double {
        guard currentStep.timer > 0 else { return 1 }
        return 1 - (Double(remainingTime) / Double(currentStep.timer))
    }

    init(steps: [Step]) {
        self.steps = steps
        self.remainingTime = steps.first?.timer ?? 0
    }

    func start() {
        guard !isFinished else { return }
        isRunning = true
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { [weak self] _ in
            self?.tick()
        }
    }

    func pause() {
        isRunning = false
        timer?.invalidate()
        timer = nil
    }

    func toggle() {
        isRunning ? pause() : start()
    }

    /// Pula manualmente para a próxima etapa
    func skip() {
        advance()
    }

    func reset() {
        pause()
        currentIndex = 0
        remainingTime = steps.first?.timer ?? 0
        isFinished = false
    }

    private func tick() {
        guard remainingTime > 0 else {
            advance()
            return
        }
        remainingTime -= 1
    }

    private func advance() {
        if currentIndex + 1 < steps.count {
            currentIndex += 1
            remainingTime = steps[currentIndex].timer
        } else {
            pause()
            isFinished = true
        }
    }

    deinit {
        timer?.invalidate()
    }
}
