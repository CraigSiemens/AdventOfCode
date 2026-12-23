import Testing
import Utilities
@testable import AdventOfCode2026

struct Day1Tests {
    let day = Day1()
    
    let input: Input = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """
    
    @Test func part1() {
        #expect(day.part1Solution(for: input) == 186276)
        #expect(day.part1Solution() == 558775350)
    }
    
    @Test func part2() {
        #expect(day.part2Solution(for: input) == 193050)
        #expect(day.part2Solution() == 85599756)
    }
}
