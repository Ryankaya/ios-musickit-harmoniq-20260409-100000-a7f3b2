import SwiftUI

enum MoodCategory: String, CaseIterable, Identifiable {
    case energized  = "Energized"
    case focused    = "Focused"
    case chill      = "Chill"
    case happy      = "Happy"
    case melancholic = "Melancholic"
    case romantic   = "Romantic"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .energized:   return "bolt.fill"
        case .focused:     return "brain.head.profile"
        case .chill:       return "leaf.fill"
        case .happy:       return "sun.max.fill"
        case .melancholic: return "cloud.rain.fill"
        case .romantic:    return "heart.fill"
        }
    }

    var gradient: [Color] {
        switch self {
        case .energized:   return [.orange, .red, .yellow]
        case .focused:     return [.blue, .indigo, .purple]
        case .chill:       return [.teal, .mint, .cyan]
        case .happy:       return [.yellow, .orange, .pink]
        case .melancholic: return [.indigo, .purple, .gray]
        case .romantic:    return [.pink, .red, .purple]
        }
    }

    var searchTerm: String {
        switch self {
        case .energized:   return "workout energy pump up"
        case .focused:     return "study focus deep work instrumental"
        case .chill:       return "chill lofi relax ambient"
        case .happy:       return "happy upbeat feel good pop"
        case .melancholic: return "sad emotional ballad"
        case .romantic:    return "romantic love songs"
        }
    }
}
