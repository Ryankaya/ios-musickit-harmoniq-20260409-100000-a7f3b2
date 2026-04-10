import Foundation

enum PlaybackStatus: Equatable {
    case stopped
    case playing
    case paused
    case loading
}

struct PlaybackState: Equatable {
    var status: PlaybackStatus = .stopped
    var currentTime: TimeInterval = 0
    var duration: TimeInterval = 0

    var progress: Double {
        guard duration > 0 else { return 0 }
        return min(currentTime / duration, 1)
    }
}
