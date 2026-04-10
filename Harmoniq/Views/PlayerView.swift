import SwiftUI

struct PlayerView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel
    @Environment(\.dismiss) private var dismiss
    @State private var isDraggingSlider = false
    @State private var dragProgress: Double = 0

    var body: some View {
        ZStack {
            backgroundLayer
            contentLayer
        }
        .ignoresSafeArea(edges: .bottom)
    }

    // MARK: - Layers

    @ViewBuilder
    private var backgroundLayer: some View {
        if let track = playerViewModel.currentTrack {
            LinearGradient(
                colors: track.auraGradient.map { $0.opacity(0.85) },
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            AuraVisualizerView(
                colors: track.auraGradient,
                isAnimating: playerViewModel.isPlaying
            )
            .frame(width: 500, height: 500)
            .blur(radius: 24)
            .opacity(0.45)
        } else {
            Color.black.ignoresSafeArea()
        }
    }

    private var contentLayer: some View {
        VStack(spacing: 0) {
            header
            Spacer()
            artworkSection
            Spacer()
            trackInfoSection
            progressSection
            controlsSection
        }
    }

    // MARK: - Subviews

    private var header: some View {
        HStack {
            Button { dismiss() } label: {
                Image(systemName: "chevron.down")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.white)
            }
            Spacer()
            Text("Now Playing")
                .font(.system(.callout, design: .rounded, weight: .semibold))
                .foregroundStyle(.white)
            Spacer()
            Image(systemName: "chevron.down").opacity(0) // balance
        }
        .padding(.horizontal, 24)
        .padding(.top, 16)
    }

    @ViewBuilder
    private var artworkSection: some View {
        if let track = playerViewModel.currentTrack {
            AsyncImage(url: track.artworkURL) { image in
                image.resizable().aspectRatio(contentMode: .fill)
            } placeholder: {
                LinearGradient(
                    colors: track.auraGradient,
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
            }
            .frame(width: 280, height: 280)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.4), radius: 30, y: 10)
            .scaleEffect(playerViewModel.isPlaying ? 1.0 : 0.88)
            .animation(.spring(response: 0.5, dampingFraction: 0.7), value: playerViewModel.isPlaying)
        }
    }

    @ViewBuilder
    private var trackInfoSection: some View {
        if let track = playerViewModel.currentTrack {
            VStack(spacing: 6) {
                Text(track.title)
                    .font(.system(.title2, design: .rounded, weight: .bold))
                    .foregroundStyle(.white)
                    .lineLimit(1)
                Text(track.artistName)
                    .font(.system(.body, design: .rounded))
                    .foregroundStyle(.white.opacity(0.8))
                    .lineLimit(1)
            }
            .padding(.horizontal, 32)
            .padding(.top, 16)
        }
    }

    private var progressSection: some View {
        VStack(spacing: 4) {
            Slider(
                value: isDraggingSlider
                    ? $dragProgress
                    : Binding(
                        get: { playerViewModel.playbackState.progress },
                        set: { _ in }
                    ),
                in: 0...1,
                onEditingChanged: { editing in
                    if editing {
                        dragProgress = playerViewModel.playbackState.progress
                    }
                    isDraggingSlider = editing
                    if !editing {
                        playerViewModel.seek(to: dragProgress)
                    }
                }
            )
            .tint(.white)
            .padding(.horizontal, 32)

            HStack {
                Text(formatTime(playerViewModel.playbackState.currentTime))
                Spacer()
                Text(formatTime(playerViewModel.playbackState.duration))
            }
            .font(.caption.monospacedDigit())
            .foregroundStyle(.white.opacity(0.7))
            .padding(.horizontal, 36)
        }
        .padding(.top, 16)
    }

    private var controlsSection: some View {
        HStack(spacing: 48) {
            Button { playerViewModel.skipToPrevious() } label: {
                Image(systemName: "backward.fill")
                    .font(.title)
                    .foregroundStyle(.white)
            }

            Button { playerViewModel.togglePlayPause() } label: {
                Image(
                    systemName: playerViewModel.isPlaying
                        ? "pause.circle.fill"
                        : "play.circle.fill"
                )
                .font(.system(size: 76))
                .foregroundStyle(.white)
            }

            Button { playerViewModel.skipToNext() } label: {
                Image(systemName: "forward.fill")
                    .font(.title)
                    .foregroundStyle(.white)
            }
        }
        .padding(.top, 24)
        .padding(.bottom, 52)
    }

    // MARK: - Helpers

    private func formatTime(_ t: TimeInterval) -> String {
        let m = Int(t) / 60
        let s = Int(t) % 60
        return String(format: "%d:%02d", m, s)
    }
}
