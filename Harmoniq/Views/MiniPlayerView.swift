import SwiftUI

struct MiniPlayerView: View {
    @EnvironmentObject var playerViewModel: PlayerViewModel

    var body: some View {
        HStack(spacing: 12) {
            if let track = playerViewModel.currentTrack {
                artworkThumbnail(for: track)

                VStack(alignment: .leading, spacing: 1) {
                    Text(track.title)
                        .font(.system(.callout, design: .rounded, weight: .semibold))
                        .lineLimit(1)
                    Text(track.artistName)
                        .font(.system(.caption, design: .rounded))
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }

                Spacer()

                controlButton(systemImage: playerViewModel.isPlaying ? "pause.fill" : "play.fill") {
                    playerViewModel.togglePlayPause()
                }

                controlButton(systemImage: "forward.fill") {
                    playerViewModel.skipToNext()
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .contentShape(Rectangle())
        .onTapGesture {
            playerViewModel.isShowingFullPlayer = true
        }
        .sheet(isPresented: $playerViewModel.isShowingFullPlayer) {
            PlayerView()
        }
    }

    @ViewBuilder
    private func artworkThumbnail(for track: Track) -> some View {
        AsyncImage(url: track.artworkURL) { image in
            image.resizable().aspectRatio(contentMode: .fill)
        } placeholder: {
            LinearGradient(
                colors: track.auraGradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        }
        .frame(width: 44, height: 44)
        .clipShape(RoundedRectangle(cornerRadius: 8))
    }

    private func controlButton(systemImage: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(.primary)
                .frame(width: 36, height: 36)
        }
        .buttonStyle(.plain)
    }
}
