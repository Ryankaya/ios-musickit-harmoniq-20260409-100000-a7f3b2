import Foundation

@MainActor
final class DiscoverViewModel: ObservableObject {
    @Published var selectedMood: MoodCategory = .energized
    @Published var moodTracks: [Track] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    private var loadTask: Task<Void, Never>?

    func loadTracks(for mood: MoodCategory) {
        loadTask?.cancel()
        selectedMood = mood
        isLoading = true
        errorMessage = nil
        moodTracks = []

        loadTask = Task {
            do {
                let result = try await MusicService.shared.fetchMoodTracks(for: mood)
                guard !Task.isCancelled else { return }
                moodTracks = result
            } catch {
                guard !Task.isCancelled else { return }
                errorMessage = "Couldn't load music. Please check your connection."
            }
            isLoading = false
        }
    }
}
