import Foundation
import MusicKit

@MainActor
final class AuthorizationViewModel: ObservableObject {
    @Published var authorizationStatus: MusicAuthorization.Status = MusicAuthorization.currentStatus
    @Published var isLoading = false

    var isAuthorized: Bool { authorizationStatus == .authorized }
    var isDenied: Bool { authorizationStatus == .denied }

    func requestAuthorization() async {
        guard authorizationStatus == .notDetermined else { return }
        isLoading = true
        authorizationStatus = await MusicService.shared.requestAuthorization()
        isLoading = false
    }
}
