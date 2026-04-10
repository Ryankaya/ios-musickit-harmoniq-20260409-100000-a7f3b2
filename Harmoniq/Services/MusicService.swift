import Foundation
import MusicKit

@MainActor
final class MusicService {
    static let shared = MusicService()

    private init() {}

    // MARK: - Authorization

    func requestAuthorization() async -> MusicAuthorization.Status {
        await MusicAuthorization.request()
    }

    var authorizationStatus: MusicAuthorization.Status {
        MusicAuthorization.currentStatus
    }

    // MARK: - Search

    func search(query: String, limit: Int = 25) async throws -> [Track] {
        var request = MusicCatalogSearchRequest(term: query, types: [Song.self])
        request.limit = limit
        let response = try await request.response()
        return response.songs.map { Track(song: $0) }
    }

    func fetchMoodTracks(for mood: MoodCategory) async throws -> [Track] {
        var request = MusicCatalogSearchRequest(term: mood.searchTerm, types: [Song.self])
        request.limit = 25
        let response = try await request.response()
        return response.songs.map { Track(song: $0) }
    }

    // MARK: - Playback

    func play(track: Track) async throws {
        let player = ApplicationMusicPlayer.shared
        player.queue = [track.song]
        try await player.play()
    }

    func togglePlayPause() async throws {
        let player = ApplicationMusicPlayer.shared
        if player.state.playbackStatus == .playing {
            player.pause()
        } else {
            try await player.play()
        }
    }

    func skipToNext() async throws {
        try await ApplicationMusicPlayer.shared.skipToNextEntry()
    }

    func skipToPrevious() async throws {
        try await ApplicationMusicPlayer.shared.skipToPreviousEntry()
    }

    func seek(to time: TimeInterval) async {
        await ApplicationMusicPlayer.shared.seek(toOffset: time)
    }

    var currentPlaybackTime: TimeInterval {
        ApplicationMusicPlayer.shared.playbackTime
    }

    var isPlaying: Bool {
        ApplicationMusicPlayer.shared.state.playbackStatus == .playing
    }
}
