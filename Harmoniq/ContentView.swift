import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authViewModel: AuthorizationViewModel
    @EnvironmentObject var playerViewModel: PlayerViewModel

    var body: some View {
        Group {
            if authViewModel.isAuthorized {
                TabView {
                    DiscoverView()
                        .tabItem { Label("Discover", systemImage: "sparkles") }
                    SearchView()
                        .tabItem { Label("Search", systemImage: "magnifyingglass") }
                }
                .safeAreaInset(edge: .bottom) {
                    if playerViewModel.currentTrack != nil {
                        MiniPlayerView()
                            .background(.ultraThinMaterial)
                    }
                }
            } else {
                AuthorizationView()
            }
        }
        .task {
            await authViewModel.requestAuthorization()
        }
    }
}
