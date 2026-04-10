import SwiftUI

struct DiscoverView: View {
    @StateObject private var viewModel = DiscoverViewModel()
    @EnvironmentObject var playerViewModel: PlayerViewModel

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    moodSelector
                    auraSection
                    trackSection
                }
                .padding(.vertical, 8)
            }
            .navigationTitle("Discover")
        }
        .task { viewModel.loadTracks(for: .energized) }
    }

    // MARK: - Sections

    private var moodSelector: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {
                ForEach(MoodCategory.allCases) { mood in
                    MoodChipView(
                        mood: mood,
                        isSelected: viewModel.selectedMood == mood
                    ) {
                        viewModel.loadTracks(for: mood)
                    }
                }
            }
            .padding(.horizontal, 16)
        }
    }

    @ViewBuilder
    private var auraSection: some View {
        if let track = playerViewModel.currentTrack {
            VStack(alignment: .leading, spacing: 10) {
                Text("Your Aura")
                    .font(.system(.headline, design: .rounded, weight: .bold))
                    .padding(.horizontal, 16)

                ZStack {
                    AuraVisualizerView(
                        colors: track.auraGradient,
                        isAnimating: playerViewModel.isPlaying
                    )
                    .frame(height: 100)
                    .clipped()

                    HStack(spacing: 14) {
                        AsyncImage(url: track.artworkURL) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            LinearGradient(
                                colors: track.auraGradient,
                                startPoint: .topLeading, endPoint: .bottomTrailing
                            )
                        }
                        .frame(width: 56, height: 56)
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                        VStack(alignment: .leading, spacing: 2) {
                            Text(track.title)
                                .font(.system(.callout, design: .rounded, weight: .semibold))
                                .foregroundStyle(.white)
                                .lineLimit(1)
                            Text(track.artistName)
                                .font(.system(.caption, design: .rounded))
                                .foregroundStyle(.white.opacity(0.8))
                                .lineLimit(1)
                        }
                        Spacer()

                        Button { playerViewModel.togglePlayPause() } label: {
                            Image(systemName: playerViewModel.isPlaying ? "pause.fill" : "play.fill")
                                .foregroundStyle(.white)
                                .padding(10)
                                .background(.white.opacity(0.2))
                                .clipShape(Circle())
                        }
                    }
                    .padding(.horizontal, 20)
                }
                .clipShape(RoundedRectangle(cornerRadius: 16))
                .padding(.horizontal, 16)
            }
        }
    }

    private var trackSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("\(viewModel.selectedMood.rawValue) Vibes")
                .font(.system(.headline, design: .rounded, weight: .bold))
                .padding(.horizontal, 16)

            if viewModel.isLoading {
                HStack { Spacer(); ProgressView(); Spacer() }.padding()
            } else if let error = viewModel.errorMessage {
                Text(error)
                    .font(.system(.callout, design: .rounded))
                    .foregroundStyle(.secondary)
                    .padding(.horizontal, 16)
            } else {
                LazyVStack(spacing: 0) {
                    ForEach(viewModel.moodTracks) { track in
                        VStack(spacing: 0) {
                            TrackRowView(
                                track: track,
                                isPlaying: playerViewModel.currentTrack?.id == track.id && playerViewModel.isPlaying,
                                onTap: { playerViewModel.play(track) }
                            )
                            .padding(.horizontal, 16)
                            .padding(.vertical, 6)
                            Divider().padding(.leading, 82)
                        }
                    }
                }
            }
        }
    }
}

// MARK: - MoodChipView

struct MoodChipView: View {
    let mood: MoodCategory
    let isSelected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            HStack(spacing: 6) {
                Image(systemName: mood.icon).font(.caption.weight(.semibold))
                Text(mood.rawValue).font(.system(.caption, design: .rounded, weight: .semibold))
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 8)
            .background(chipBackground)
            .foregroundStyle(isSelected ? .white : .primary)
            .clipShape(Capsule())
        }
        .buttonStyle(.plain)
        .animation(.spring(response: 0.3), value: isSelected)
    }

    @ViewBuilder
    private var chipBackground: some View {
        if isSelected {
            LinearGradient(
                colors: mood.gradient,
                startPoint: .leading,
                endPoint: .trailing
            )
        } else {
            Color(.systemGray5)
        }
    }
}
