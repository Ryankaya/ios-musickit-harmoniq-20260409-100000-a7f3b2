import Foundation
import SwiftUI
import MusicKit

struct Track: Identifiable, Equatable {
    let id: String
    let title: String
    let artistName: String
    let albumTitle: String
    let artworkURL: URL?
    let duration: TimeInterval?
    let genreNames: [String]
    let song: Song

    init(song: Song) {
        self.id = song.id.rawValue
        self.title = song.title
        self.artistName = song.artistName
        self.albumTitle = song.albumTitle ?? ""
        self.artworkURL = song.artwork?.url(width: 500, height: 500)
        self.duration = song.duration
        self.genreNames = song.genreNames
        self.song = song
    }

    var auraGradient: [Color] {
        AuraGenerator.gradient(for: genreNames.first ?? "Pop")
    }

    static func == (lhs: Track, rhs: Track) -> Bool {
        lhs.id == rhs.id
    }
}
