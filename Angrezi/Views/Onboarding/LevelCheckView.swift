import SwiftUI

// MARK: - English Level

enum EnglishLevel: String, CaseIterable, Identifiable {
    case beginner
    case basic
    case intermediate

    var id: String { rawValue }

    var hindiLabel: String {
        switch self {
        case .beginner: "बिल्कुल नहीं"
        case .basic: "थोड़ा-बहुत"
        case .intermediate: "कुछ जानती हूँ"
        }
    }

    var englishLabel: String {
        switch self {
        case .beginner: "Complete beginner"
        case .basic: "A little"
        case .intermediate: "Some knowledge"
        }
    }

    var iconName: String {
        switch self {
        case .beginner: "star"
        case .basic: "star.leadinghalf.filled"
        case .intermediate: "star.fill"
        }
    }

    var description: String {
        switch self {
        case .beginner: "मुझे अंग्रेज़ी बिल्कुल नहीं आती"
        case .basic: "मैं कुछ शब्द जानती हूँ"
        case .intermediate: "मैं छोटे वाक्य बना सकती हूँ"
        }
    }
}

// MARK: - LevelCheckView

struct LevelCheckView: View {
    @Binding var selectedLevel: EnglishLevel?

    @State private var contentOpacity: Double = 0

    var body: some View {
        VStack(spacing: 0) {
            // Title
            Text("क्या आप कुछ अंग्रेज़ी जानती हैं?")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.lg)

            Text("Do you know some English?")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.top, Theme.Spacing.xs)

            // Level option cards
            VStack(spacing: Theme.Spacing.md) {
                ForEach(EnglishLevel.allCases) { level in
                    LevelCard(
                        level: level,
                        isSelected: selectedLevel == level,
                        action: {
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                                selectedLevel = level
                            }
                        }
                    )
                }
            }
            .padding(.top, Theme.Spacing.xl)
            .opacity(contentOpacity)

            // Reassurance message
            Text("चिंता न करें, हम आपके स्तर के अनुसार सिखाएंगे!")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.xl)
                .opacity(contentOpacity)

            Text("Don't worry, we'll teach at your level!")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary.opacity(0.7))
                .padding(.top, Theme.Spacing.xs)
                .opacity(contentOpacity)

            Spacer()
        }
        .frame(maxWidth: .infinity)
        .onAppear {
            withAnimation(.easeOut(duration: 0.4).delay(0.1)) {
                contentOpacity = 1.0
            }
        }
    }
}

// MARK: - Level Card

private struct LevelCard: View {
    let level: EnglishLevel
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.md) {
                // Icon
                Image(systemName: level.iconName)
                    .font(.system(size: 28))
                    .foregroundStyle(isSelected ? .white : Theme.Colors.primary)
                    .frame(width: 48, height: 48)
                    .background(
                        Circle()
                            .fill(isSelected ? Theme.Colors.primary.opacity(0.2) : Theme.Colors.primary.opacity(0.1))
                    )

                // Labels
                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                    Text(level.hindiLabel)
                        .font(.system(size: 18, weight: .semibold, design: .rounded))
                        .foregroundStyle(isSelected ? .white : Theme.Colors.textPrimary)

                    Text(level.englishLabel)
                        .font(.system(size: 14, weight: .regular, design: .rounded))
                        .foregroundStyle(isSelected ? .white.opacity(0.8) : Theme.Colors.textSecondary)

                    Text(level.description)
                        .font(.system(size: 13, weight: .regular, design: .rounded))
                        .foregroundStyle(isSelected ? .white.opacity(0.7) : Theme.Colors.textSecondary.opacity(0.8))
                }

                Spacer()

                // Selection indicator
                Image(systemName: isSelected ? "checkmark.circle.fill" : "circle")
                    .font(.system(size: 24))
                    .foregroundStyle(isSelected ? .white : Theme.Colors.textSecondary.opacity(0.3))
            }
            .padding(Theme.Spacing.md)
            .frame(maxWidth: .infinity, minHeight: 80)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(isSelected ? Theme.Colors.primary : Theme.Colors.surface)
            )
            .overlay(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .strokeBorder(
                        isSelected ? Theme.Colors.primary : Theme.Colors.textSecondary.opacity(0.15),
                        lineWidth: isSelected ? 2 : 1
                    )
            )
            .shadow(
                color: isSelected ? Theme.Colors.primary.opacity(0.3) : .black.opacity(0.06),
                radius: isSelected ? 8 : 4,
                x: 0,
                y: isSelected ? 4 : 2
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel("\(level.hindiLabel), \(level.englishLabel)")
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var selectedLevel: EnglishLevel? = .basic

        var body: some View {
            LevelCheckView(selectedLevel: $selectedLevel)
                .padding(.horizontal, Theme.Layout.screenPadding)
                .background(Theme.Colors.background)
        }
    }

    return PreviewWrapper()
}
