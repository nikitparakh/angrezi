import SwiftUI

struct ReviewCardView: View {
    let entry: VocabularyEntry
    let onRate: (Int) -> Void

    @State private var isFlipped = false
    @State private var flipDegrees: Double = 0

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            // Card
            ZStack {
                // Back side (Hindi translation)
                backSide
                    .opacity(isFlipped ? 1 : 0)
                    .rotation3DEffect(
                        .degrees(isFlipped ? 0 : 180),
                        axis: (x: 0, y: 1, z: 0)
                    )

                // Front side (English word)
                frontSide
                    .opacity(isFlipped ? 0 : 1)
                    .rotation3DEffect(
                        .degrees(isFlipped ? -180 : 0),
                        axis: (x: 0, y: 1, z: 0)
                    )
            }
            .frame(maxWidth: .infinity, minHeight: 280)
            .onTapGesture {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                    isFlipped.toggle()
                }
            }

            // Tap hint or rating buttons
            if !isFlipped {
                Text("टैप करके देखें (Tap to flip)")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            } else {
                ratingButtons
            }
        }
    }

    // MARK: - Front Side

    private var frontSide: some View {
        VStack(spacing: Theme.Spacing.md) {
            Spacer()

            // English word
            Text(entry.englishWord)
                .font(.system(size: 36, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            // Audio play button
            AudioPlayButton(audioFile: entry.audio?.wordNormal, size: 48)

            // Part of speech tag
            Text(entry.partOfSpeech)
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.primary)
                .padding(.horizontal, Theme.Spacing.md)
                .padding(.vertical, Theme.Spacing.xs)
                .background(
                    Capsule()
                        .fill(Theme.Colors.primary.opacity(0.12))
                )

            Spacer()
        }
        .padding(Theme.Layout.cardPadding)
        .frame(maxWidth: .infinity, minHeight: 280)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 6)
        )
    }

    // MARK: - Back Side

    private var backSide: some View {
        VStack(spacing: Theme.Spacing.md) {
            Spacer()

            // Hindi translation
            Text(entry.hindiTranslation)
                .font(.system(size: 32, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            // Transliteration
            Text(entry.hindiTransliteration)
                .font(Theme.Typography.headline)
                .foregroundStyle(Theme.Colors.primary)

            // Example sentence (first one if available)
            if let example = entry.exampleSentences.first {
                VStack(spacing: Theme.Spacing.xs) {
                    Divider()
                        .padding(.horizontal, Theme.Spacing.lg)

                    Text(example.en)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textPrimary)
                        .multilineTextAlignment(.center)
                        .italic()

                    Text(example.hi)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .multilineTextAlignment(.center)
                }
                .padding(.top, Theme.Spacing.sm)
            }

            Spacer()
        }
        .padding(Theme.Layout.cardPadding)
        .frame(maxWidth: .infinity, minHeight: 280)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 6)
        )
    }

    // MARK: - Rating Buttons

    private var ratingButtons: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Text("कितना आसान था? (How easy was it?)")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)

            HStack(spacing: Theme.Spacing.sm) {
                RatingButton(quality: 1, label: "गलत", color: Theme.Colors.error) {
                    onRate(1)
                }

                RatingButton(quality: 2, label: "कठिन", color: Theme.Colors.warning) {
                    onRate(2)
                }

                RatingButton(quality: 3, label: "ठीक", color: Theme.Colors.warning.opacity(0.7)) {
                    onRate(3)
                }

                RatingButton(quality: 4, label: "अच्छा", color: Theme.Colors.success.opacity(0.8)) {
                    onRate(4)
                }

                RatingButton(quality: 5, label: "आसान", color: Theme.Colors.success) {
                    onRate(5)
                }
            }
        }
    }
}

// MARK: - Rating Button

private struct RatingButton: View {
    let quality: Int
    let label: String
    let color: Color
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: 2) {
                Text("\(quality)")
                    .font(.system(size: 16, weight: .bold, design: .rounded))
                    .foregroundStyle(color)

                Text(label)
                    .font(.system(size: 10, weight: .medium, design: .rounded))
                    .foregroundStyle(color)
            }
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(color.opacity(0.12))
            )
        }
        .buttonStyle(.plain)
    }
}
