import Foundation
import Testing
@testable import Vortex

struct UpdateTests {
    let drawSize = CGSize(width: 400, height: 800)

    @Test func longPauseCreatesNoBacklogOfParticles() throws {
        let system = VortexSystem(tags: ["circle"], birthRate: 400, lifespan: 3)
        var date = Date.now

        // Stop on the frame that switches emission off, so the next update switches it back on.
        for _ in 0..<120 {
            date += 1.0 / 60
            system.update(date: date, drawSize: drawSize)
            if !system.isEmitting { break }
        }
        try #require(!system.isEmitting)

        system.update(date: date + 600, drawSize: drawSize)

        #expect(Double(system.particles.count) <= system.birthRate)
    }

    @Test func startTimeOffsetStillSkipsForwards() {
        let system = VortexSystem(tags: ["circle"], birthRate: 100, lifespan: 10, startTimeOffset: 5)

        system.update(date: .now, drawSize: drawSize)

        // About five seconds' worth of particles, not one frame's worth.
        #expect(system.particles.count > 400)
    }
}
