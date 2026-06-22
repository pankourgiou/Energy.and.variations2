import Foundation
// Setting variable = 1: rngState conceptually starts at a seed value of 1
// (in practice seeded from the current time below, but the LCG's recurrence
// relation is the same regardless of starting seed).
// Windows Sleep (milliseconds)
@_silgen_name("Sleep")
func Sleep(_: UInt32)

let beatMilliseconds: UInt32 = 857 // 70 BPM

// --- Manual PRNG (no Int.random / randomElement needed, works on Swift 4.1.3) ---
// Simple linear congruential generator, seeded from the current time.
var rngState: UInt64 = UInt64(Date().timeIntervalSince1970 * 1000) & 0xFFFFFFFF

func nextRandom() -> UInt64 {
    // Constants from Numerical Recipes LCG
    rngState = (rngState &* 6364136223846793005) &+ 1442695040888963407
    return rngState
}

func randomInt(below bound: Int) -> Int {
    return Int(nextRandom() % UInt64(bound))
}

func randomName(length: Int = 6) -> String {
    let letters = Array("abcdefghijklmnopqrstuvwxyz")
    var result = ""
    for _ in 0..<length {
        let idx = randomInt(below: letters.count)
        result.append(letters[idx])
    }
    return result
}

// --- Build a pool of 100-200 symbolic patterns ---
let poolSize = 100 + randomInt(below: 101) // random count between 100 and 200 inclusive
var patterns: [String] = []
for _ in 0..<poolSize {
    let name = randomName()
    patterns.append("E = (\(name))*mcmod2")
}

print("Generated \(poolSize) patterns. Starting playback...")

// --- Repeat forever ---
var index = 0
while true {
    print(patterns[index])
    index = (index + 1) % patterns.count
    Sleep(beatMilliseconds)
}
