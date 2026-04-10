import SwiftUI

/// Animated multi-layered radial gradient that pulses and rotates to visualize the "sonic aura" of a track.
struct AuraVisualizerView: View {
    let colors: [Color]
    let isAnimating: Bool

    @State private var scale1: CGFloat = 1.0
    @State private var scale2: CGFloat = 0.75
    @State private var scale3: CGFloat = 0.55
    @State private var rotation: Double = 0

    var body: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .fill(
                        RadialGradient(
                            colors: [
                                colors[index % colors.count].opacity(0.65),
                                colors[(index + 1) % colors.count].opacity(0.3),
                                .clear
                            ],
                            center: .center,
                            startRadius: 0,
                            endRadius: 180
                        )
                    )
                    .scaleEffect(index == 0 ? scale1 : index == 1 ? scale2 : scale3)
                    .rotationEffect(.degrees(rotation + Double(index) * 120))
                    .blendMode(.screen)
            }
        }
        .onChange(of: isAnimating) { _, animating in
            animating ? startAnimation() : stopAnimation()
        }
        .onAppear {
            if isAnimating { startAnimation() }
        }
    }

    private func startAnimation() {
        withAnimation(.easeInOut(duration: 1.6).repeatForever(autoreverses: true)) {
            scale1 = 1.35
        }
        withAnimation(.easeInOut(duration: 2.1).repeatForever(autoreverses: true)) {
            scale2 = 1.05
        }
        withAnimation(.easeInOut(duration: 1.8).repeatForever(autoreverses: true)) {
            scale3 = 0.85
        }
        withAnimation(.linear(duration: 9).repeatForever(autoreverses: false)) {
            rotation = 360
        }
    }

    private func stopAnimation() {
        withAnimation(.easeOut(duration: 0.6)) {
            scale1 = 1.0
            scale2 = 0.75
            scale3 = 0.55
        }
    }
}
