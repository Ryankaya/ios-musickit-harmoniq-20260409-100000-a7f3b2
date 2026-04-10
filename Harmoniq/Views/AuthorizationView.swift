import SwiftUI

struct AuthorizationView: View {
    @EnvironmentObject var authViewModel: AuthorizationViewModel

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [.purple, .pink, .orange],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer()

                VStack(spacing: 20) {
                    Image(systemName: "music.note.list")
                        .font(.system(size: 88))
                        .foregroundStyle(.white)
                        .symbolEffect(.pulse)

                    Text("Harmoniq")
                        .font(.system(size: 46, weight: .black, design: .rounded))
                        .foregroundStyle(.white)

                    Text("Discover music that matches your mood.\nFeel the aura of every song.")
                        .font(.system(.body, design: .rounded))
                        .foregroundStyle(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }

                Spacer()

                VStack(spacing: 16) {
                    if authViewModel.isDenied {
                        Text("Apple Music access was denied.\nEnable it in Settings to continue.")
                            .font(.system(.callout, design: .rounded))
                            .foregroundStyle(.white.opacity(0.9))
                            .multilineTextAlignment(.center)
                            .padding(.horizontal, 32)

                        openSettingsButton
                    } else {
                        connectButton
                    }
                }
                .padding(.bottom, 52)
            }
        }
    }

    private var connectButton: some View {
        Button {
            Task { await authViewModel.requestAuthorization() }
        } label: {
            HStack(spacing: 10) {
                if authViewModel.isLoading {
                    ProgressView().tint(.purple)
                } else {
                    Image(systemName: "music.note")
                    Text("Connect Apple Music")
                        .font(.system(.body, design: .rounded, weight: .semibold))
                }
            }
            .foregroundStyle(.purple)
            .frame(maxWidth: .infinity)
            .padding()
            .background(.white)
            .clipShape(Capsule())
            .padding(.horizontal, 32)
        }
        .disabled(authViewModel.isLoading)
    }

    private var openSettingsButton: some View {
        Button {
            if let url = URL(string: UIApplication.openSettingsURLString) {
                UIApplication.shared.open(url)
            }
        } label: {
            Text("Open Settings")
                .font(.system(.body, design: .rounded, weight: .semibold))
                .foregroundStyle(.purple)
                .frame(maxWidth: .infinity)
                .padding()
                .background(.white)
                .clipShape(Capsule())
                .padding(.horizontal, 32)
        }
    }
}
