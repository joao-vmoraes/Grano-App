import Foundation

/// Pure countdown state; elapsed time comes from a monotonic clock, not timer callbacks.
struct BrewCountdown {
    let durations: [TimeInterval]
    private(set) var index = 0
    private(set) var remaining: TimeInterval
    private(set) var isRunning = false
    private(set) var isFinished: Bool
    private var lastUpdate: TimeInterval?

    init(durations: [Int]) {
        self.durations = durations.map { TimeInterval(max(0, $0)) }
        remaining = self.durations.first ?? 0
        isFinished = durations.isEmpty
    }

    var seconds: Int { Int(ceil(remaining)) }
    var progress: Double {
        guard !isFinished else { return 1 }
        guard durations[index] > 0 else { return 1 }
        return min(1, max(0, 1 - remaining / durations[index]))
    }

    mutating func start(at now: TimeInterval) {
        guard !isRunning, !isFinished else { return }
        isRunning = true
        lastUpdate = now
        update(at: now)
    }

    mutating func update(at now: TimeInterval) {
        guard isRunning, let lastUpdate else { return }
        var elapsed = max(0, now - lastUpdate)
        self.lastUpdate = now
        while !isFinished && elapsed >= remaining {
            elapsed -= remaining
            advance()
        }
        if !isFinished { remaining -= elapsed }
    }

    mutating func pause(at now: TimeInterval) {
        update(at: now)
        isRunning = false
        lastUpdate = nil
    }

    mutating func skip(at now: TimeInterval) {
        guard !isFinished else { return }
        advance()
        lastUpdate = isRunning ? now : nil
    }

    mutating func reset() {
        index = 0
        remaining = durations.first ?? 0
        isRunning = false
        isFinished = durations.isEmpty
        lastUpdate = nil
    }

    private mutating func advance() {
        if index + 1 < durations.count {
            index += 1
            remaining = durations[index]
        } else {
            remaining = 0
            isFinished = true
            isRunning = false
            lastUpdate = nil
        }
    }
}
