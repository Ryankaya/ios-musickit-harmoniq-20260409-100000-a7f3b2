import Foundation

@MainActor
final class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var tracks: [Track] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private var searchTask: Task<Void, Never>?

    func search() {
        searchTask?.cancel()
        let query = searchText.trimmingCharacters(in: .whitespaces)
        guard !query.isEmpty else {
            tracks = []
            errorMessage = nil
            return
        }

        searchTask = Task {
            // Debounce
            try? await Task.sleep(for: .milliseconds(300))
            guard !Task.isCancelled else { return }

            isLoading = true
            errorMessage = nil

            do {
                tracks = try await MusicService.shared.search(query: query)
            } catch {
                if !Task.isCancelled {
                    errorMessage = "Couldn't search Apple Music. Check your connection."
                    tracks = []
                }
            }

            isLoading = false
        }
    }

    func clearSearch() {
        searchTask?.cancel()
        searchText = ""
        tracks = []
        errorMessage = nil
    }
}
