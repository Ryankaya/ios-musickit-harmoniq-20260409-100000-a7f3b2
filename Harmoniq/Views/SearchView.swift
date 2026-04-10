import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel = SearchViewModel()
    @EnvironmentObject var playerViewModel: PlayerViewModel

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    loadingView
                } else if let error = viewModel.errorMessage {
                    errorView(message: error)
                } else if viewModel.tracks.isEmpty && !viewModel.searchText.isEmpty {
                    ContentUnavailableView.search(text: viewModel.searchText)
                } else if viewModel.tracks.isEmpty {
                    emptyStateView
                } else {
                    trackList
                }
            }
            .navigationTitle("Search")
            .searchable(text: $viewModel.searchText, prompt: "Songs, artists, albums…")
            .onChange(of: viewModel.searchText) { _, _ in viewModel.search() }
        }
    }

    // MARK: - Subviews

    private var loadingView: some View {
        VStack {
            ProgressView()
            Text("Searching Apple Music…")
                .font(.system(.callout, design: .rounded))
                .foregroundStyle(.secondary)
                .padding(.top, 8)
        }
    }

    private func errorView(message: String) -> some View {
        ContentUnavailableView(
            "Couldn't Search",
            systemImage: "exclamationmark.circle",
            description: Text(message)
        )
    }

    private var emptyStateView: some View {
        ContentUnavailableView(
            "Find Your Sound",
            systemImage: "waveform.and.magnifyingglass",
            description: Text("Search millions of songs on Apple Music")
        )
    }

    private var trackList: some View {
        List(viewModel.tracks) { track in
            TrackRowView(
                track: track,
                isPlaying: playerViewModel.currentTrack?.id == track.id && playerViewModel.isPlaying,
                onTap: { playerViewModel.play(track) }
            )
            .listRowBackground(Color.clear)
            .listRowSeparatorTint(.secondary.opacity(0.3))
        }
        .listStyle(.plain)
    }
}
