import Testing
import Utilities
@testable import AdventOfCode2026

struct Day2Tests {
    let day = Day2()
        
    @Test func part1() {
        #expect(day.part1Solution(for: "obbvb") == 16)
        #expect(day.part1Solution(for: "roygbv") == 11)
        #expect(day.part1Solution(for: "vbgyor") == 30)
        #expect(day.part1Solution(for: "vvvvvv") == 35)

        #expect(day.part1Solution() == 3660)
    }
    
    @Test func part2() {
        #expect(day.part2Solution(for: "rybryb") == 32)
        #expect(day.part2Solution(for: "vrvbvg") == 33)
        #expect(day.part2Solution(for: "groovyyoyo") == 55)
        #expect(day.part2Solution(for: "roygbvroygbvroygbv") == 103)

        #expect(day.part2Solution() == 6067)
    }
}
