import Algorithms
import Foundation
import Utilities

public struct Day2: Day {
    public func part1Solution(for input: Input) -> Int {
        var steps = 0
        
        for waypoint in input.characters {
            let nextWaypoint = switch waypoint {
            case "r": 0
            case "o": 1
            case "y": 2
            case "g": 3
            case "b": 4
            case "v": 5
            default: fatalError()
            }
            
            let currentWaypoint = steps % 6
            
            steps += nextWaypoint - currentWaypoint
            if nextWaypoint <= currentWaypoint {
                steps += 6
            }
        }
        
        return steps
    }
    
    public func part2Solution(for input: Input) -> Int {
        var waypoints = input.characters
            .map {
                switch $0 {
                case "r": 0
                case "o": 1
                case "y": 2
                case "g": 3
                case "b": 4
                case "v": 5
                default: fatalError()
                }
            }
            .countElements()
        
        var steps = 0

        while !waypoints.isEmpty {
            let currentWaypoint = steps % 6
            
            var nextWaypoint = currentWaypoint
            while waypoints[nextWaypoint, default: 0] == 0 {
                nextWaypoint = (6 + nextWaypoint - 1) % 6
            }
            
            if waypoints[nextWaypoint] == 1 {
                waypoints[nextWaypoint] = nil
            } else {
                waypoints[nextWaypoint, default: 0] -= 1
            }
            
            steps += nextWaypoint - currentWaypoint
            if nextWaypoint <= currentWaypoint {
                steps += 6
            }
        }
        
        return steps
    }
}
