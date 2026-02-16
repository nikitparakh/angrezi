import SwiftUI

struct OnboardingCompleteView: View {
    let onComplete: () -> Void

    @State private var starScale: CGFloat = 0.1
    @State private var contentOpacity: Double = 0
    @State private var buttonOpacity: Double = 0
    @State private var confettiParticles: [ConfettiParticle] = []

    var body: some View {
        ZStack {
            // Confetti layer
            ForEach(confettiParticles) { particle in
                ConfettiPieceView(particle: particle)
            }

            VStack(spacing: 0) {
                Spacer()

                // Celebration icon
                Image(systemName: "star.circle.fill")
                    .font(.system(size: 90))
                    .foregroundStyle(Theme.Colors.primary)
                    .scaleEffect(starScale)

                // Ready text
                Text("तैयार हैं!")
                    .font(.system(size: 36, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .padding(.top, Theme.Spacing.lg)
                    .opacity(contentOpacity)

                Text("You're ready!")
                    .font(Theme.Typography.title2)
                    .foregroundStyle(Theme.Colors.textSecondary)
                    .padding(.top, Theme.Spacing.xs)
                    .opacity(contentOpacity)

                // Motivational message
                VStack(spacing: Theme.Spacing.sm) {
                    Text("हर दिन कुछ नया सीखें,")
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    Text("छोटे-छोटे कदम से बड़ी मंज़िल तक!")
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    Text("Learn something new every day,")
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .padding(.top, Theme.Spacing.xs)

                    Text("small steps lead to great destinations!")
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.xl)
                .padding(.horizontal, Theme.Spacing.md)
                .opacity(contentOpacity)

                // Daily goal info
                HStack(spacing: Theme.Spacing.md) {
                    Image(systemName: "clock.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(Theme.Colors.primary)

                    VStack(alignment: .leading, spacing: 2) {
                        Text("रोज़ सिर्फ़ 15 मिनट")
                            .font(.system(size: 15, weight: .medium, design: .rounded))
                            .foregroundStyle(Theme.Colors.textPrimary)

                        Text("Just 15 minutes a day")
                            .font(.system(size: 13, weight: .regular, design: .rounded))
                            .foregroundStyle(Theme.Colors.textSecondary)
                    }
                }
                .padding(Theme.Spacing.md)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.primary.opacity(0.1))
                )
                .padding(.top, Theme.Spacing.xl)
                .opacity(contentOpacity)

                Spacer()

                // Begin button
                LargeButton(
                    "शुरू करें! (Let's begin!)",
                    icon: "arrow.right",
                    style: .success,
                    action: onComplete
                )
                .padding(.bottom, Theme.Spacing.xl)
                .opacity(buttonOpacity)
            }
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            // Star entrance animation
            withAnimation(.spring(response: 0.5, dampingFraction: 0.6)) {
                starScale = 1.0
            }

            // Content fade in
            withAnimation(.easeOut(duration: 0.5).delay(0.3)) {
                contentOpacity = 1.0
            }

            // Button fade in
            withAnimation(.easeOut(duration: 0.4).delay(0.7)) {
                buttonOpacity = 1.0
            }

            // Launch confetti
            launchConfetti()
        }
    }

    // MARK: - Confetti

    private func launchConfetti() {
        let colors: [Color] = [
            Theme.Colors.primary,
            Theme.Colors.success,
            Theme.Colors.warning,
            Color(hex: "9B59B6"),
            Color(hex: "3498DB")
        ]

        for i in 0..<30 {
            let particle = ConfettiParticle(
                id: i,
                color: colors[i % colors.count],
                startX: CGFloat.random(in: 0...1),
                startY: CGFloat.random(in: -0.3...(-0.1)),
                endX: CGFloat.random(in: -0.2...1.2),
                endY: CGFloat.random(in: 0.8...1.3),
                rotation: Double.random(in: 0...360),
                delay: Double.random(in: 0...0.6),
                duration: Double.random(in: 1.5...2.5),
                size: CGFloat.random(in: 6...12)
            )
            confettiParticles.append(particle)
        }
    }
}

// MARK: - Confetti Particle Model

private struct ConfettiParticle: Identifiable {
    let id: Int
    let color: Color
    let startX: CGFloat
    let startY: CGFloat
    let endX: CGFloat
    let endY: CGFloat
    let rotation: Double
    let delay: Double
    let duration: Double
    let size: CGFloat
}

// MARK: - Confetti Piece View

private struct ConfettiPieceView: View {
    let particle: ConfettiParticle

    @State private var isAnimating = false

    var body: some View {
        GeometryReader { geometry in
            RoundedRectangle(cornerRadius: 2)
                .fill(particle.color)
                .frame(width: particle.size, height: particle.size * 0.6)
                .rotationEffect(.degrees(isAnimating ? particle.rotation + 360 : 0))
                .position(
                    x: geometry.size.width * (isAnimating ? particle.endX : particle.startX),
                    y: geometry.size.height * (isAnimating ? particle.endY : particle.startY)
                )
                .opacity(isAnimating ? 0 : 1)
                .onAppear {
                    withAnimation(
                        .easeOut(duration: particle.duration)
                        .delay(particle.delay)
                    ) {
                        isAnimating = true
                    }
                }
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    OnboardingCompleteView(onComplete: {})
        .padding(.horizontal, Theme.Layout.screenPadding)
        .background(Theme.Colors.background)
}
