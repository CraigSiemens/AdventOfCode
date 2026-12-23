import Algorithms
import Foundation
import Utilities

public struct Day1: Day {
    public func part1Solution(for input: Input) -> Int {
        input.lines.integers
            .countElements()
            .sorted { $0.value > $1.value }
            .prefix(3)
            .map(\.key)
            .product()
    }
    
    public func part2Solution(for input: Input) -> Int {
        input.lines.integers
            .countElements()
            .sorted { $0.value < $1.value }
            .prefix(3)
            .map(\.key)
            .product()
    }
}
