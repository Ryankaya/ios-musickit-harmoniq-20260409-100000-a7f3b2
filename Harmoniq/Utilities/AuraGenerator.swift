import SwiftUI

enum AuraGenerator {
    /// Returns a 3-color gradient representing the sonic aura of a given genre.
    static func gradient(for genre: String) -> [Color] {
        let g = genre.lowercased()
        switch true {
        case g.contains("pop"):
            return [.pink, .purple, .orange]
        case g.contains("rock") || g.contains("metal") || g.contains("punk"):
            return [.red, .orange, Color(red: 0.15, green: 0.15, blue: 0.15)]
        case g.contains("jazz") || g.contains("soul") || g.contains("blues"):
            return [.purple, .indigo, .teal]
        case g.contains("classical") || g.contains("orchestral"):
            return [.mint, .teal, .cyan]
        case g.contains("hip") || g.contains("rap") || g.contains("r&b"):
            return [.yellow, .orange, .red]
        case g.contains("electronic") || g.contains("dance") || g.contains("edm"):
            return [.cyan, .blue, .purple]
        case g.contains("country") || g.contains("folk") || g.contains("bluegrass"):
            return [Color(red: 0.6, green: 0.4, blue: 0.2), .orange, .yellow]
        case g.contains("ambient") || g.contains("new age"):
            return [.teal, .mint, Color(red: 0.5, green: 0.8, blue: 0.9)]
        default:
            return [.blue, .purple, .pink]
        }
    }
}
