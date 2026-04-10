import Foundation
import MusicKit
import Combine
import SwiftUI

@MainActor
final class PlayerViewModel: ObservableObject {
    @Published var currentTrack: Track?
    @Published var playbackState = PlaybackState()
    @Published var isShowingFullPlayer = false

    private var cancellables = Set<AnyCancellable>()
    private var progressTimer: Timer?

    init() {
        setupPlayerObserver()
        startProgressTimer()
    }

    // MARK: - Setup

    private func setupPlayerObserver() {
        ApplicationMusicPlayer.shared.state.objectWillChange
            .receive(on: RunLoop.main)
            .sink { [weak self] in
                self?.syncPlaybackStatus()
            }
            .store(in: &cancellables)
    }

    private func startProgressTimer() {
        progressTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            Task { @MainActor [weak self] in
                self?.updateProgress()
            }
        }
    }

    // MARK: - State Sync

    private func syncPlaybackStatus() {
        switch ApplicationMusicPlayer.shared.state.playbackStatus {
        case .playing:       playbackState.status = .playing
        case .paused:        playbackState.status = .paused
        case .stopped, .interrupted: playbackState.status = .stopped
        default:             playbackState.status = .loading
        }
    }

    private func updateProgress() {
        playbackState.currentTime = MusicService.shared.currentPlaybackTime
        playbackState.duration = currentTrack?.duration ?? 0
    }

    // MARK: - Playback Controls

    func play(_ track: Track) {
        currentTrack = track
        playbackState.status = .loading
        Task {
            do {
                try await MusicService.shared.play(track: track)
            } catch {
                playbackState.status = .stopped
            }
        }
    }

    func togglePlayPause() {
        Task {
            try? await MusicService.shared.togglePlayPause()
        }
    }

    func skipToNext() {
        Task { try? await MusicService.shared.skipToNext() }
    }

    func skipToPrevious() {
        Task { try? await MusicService.shared.skipToPrevious() }
    }

    func seek(to progress: Double) {
        let time = progress * (currentTrack?.duration ?? 0)
        Task { await MusicService.shared.seek(to: time) }
    }

    // MARK: - Computed

    var isPlaying: Bool { playbackState.status == .playing }

    deinit {
        progressTimer?.invalidate()
    }
}
