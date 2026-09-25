import Foundation

@main
struct CountdownTests {
    static func main() {
        var timer = BrewCountdown(durations: [3, 2])
        timer.start(at: 0)
        timer.start(at: 1) // Repeated start must not reset the reference clock.
        timer.update(at: 3)
        assert(timer.index == 1 && timer.seconds == 2)
        timer.pause(at: 3.5)
        timer.update(at: 100)
        assert(timer.remaining == 1.5 && !timer.isRunning)
        timer.start(at: 100)
        timer.update(at: 101.5)
        assert(timer.isFinished && timer.seconds == 0 && !timer.isRunning)
        timer.reset()
        assert(timer.index == 0 && timer.seconds == 3 && !timer.isFinished)
        timer.skip(at: 102)
        assert(timer.index == 1 && !timer.isRunning)
        timer.skip(at: 103)
        assert(timer.isFinished)
        var empty = BrewCountdown(durations: [])
        empty.start(at: 0)
        empty.skip(at: 0)
        assert(empty.isFinished && empty.progress == 1)
        var delayed = BrewCountdown(durations: [0, -1, 2, 3])
        delayed.start(at: 0)
        assert(delayed.index == 2)
        delayed.update(at: 20)
        assert(delayed.isFinished && delayed.seconds == 0)
        print("Countdown checks passed: boundaries, pause/resume, repeated start, skip, reset, empty and delayed updates.")
    }
}
