import SwiftUI

@main
struct HarmoniqApp: App {
    @StateObject private var authViewModel = AuthorizationViewModel()
    @StateObject private var playerViewModel = PlayerViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .environmentObject(playerViewModel)
        }
    }
}
