import SwiftUI
import SwiftData

struct VocabularyDetailView: View {
    let vocabularyId: String

    @Environment(ContentService.self) private var contentService
    @Environment(AudioService.self) private var audioService
    @Environment(ProgressService.self) private var progressService

    private var entry: VocabularyEntry? {
        contentService.vocabularyEntry(byId: vocabularyId)
    }

    private var vocabProgress: VocabularyProgress? {
        progressService.vocabularyProgress(for: vocabularyId)
    }

    // MARK: - Body

    var body: some View {
        if let entry {
            ScrollView {
                VStack(spacing: Theme.Spacing.lg) {
                    wordCard(entry)
                    translationSection(entry)
                    pronunciationSection(entry)
                    exampleSentencesSection(entry)
                    relatedWordsSection(entry)
                    collocationsSection(entry)
                    culturalNoteSection(entry)
                    srsStatusSection
                }
                .padding(.horizontal, Theme.Layout.screenPadding)
                .padding(.bottom, Theme.Spacing.xl)
            }
            .background(Theme.Colors.background)
            .navigationBarTitleDisplayMode(.inline)
        } else {
            emptyState
        }
    }

    // MARK: - Word Card (Hero)

    private func wordCard(_ entry: VocabularyEntry) -> some View {
        VStack(spacing: Theme.Spacing.md) {
            // English word — large
            Text(entry.englishWord)
                .font(.system(size: 40, weight: .bold, design: .rounded))
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            // Audio play button
            HStack(spacing: Theme.Spacing.md) {
                AudioPlayButton(
                    audioFile: entry.audio?.wordNormal,
                    englishText: entry.englishWord,
                    size: 56
                )

                if entry.audio?.wordSlow != nil {
                    Button {
                        audioService.playAudio(filename: entry.audio?.wordSlow, englishText: nil)
                    } label: {
                        HStack(spacing: Theme.Spacing.xs) {
                            Image(systemName: "tortoise.fill")
                                .font(.system(size: 16, weight: .medium))
                            Text("धीमा")
                                .font(Theme.Typography.caption)
                        }
                        .foregroundStyle(Theme.Colors.primary)
                        .frame(height: 48)
                        .padding(.horizontal, Theme.Spacing.md)
                        .background(
                            Capsule()
                                .fill(Theme.Colors.primary.opacity(0.12))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }

            // Part of speech + CEFR level badges
            HStack(spacing: Theme.Spacing.sm) {
                partOfSpeechBadge(entry.partOfSpeech)
                cefrBadge(entry.cefrLevel)
            }
        }
        .padding(Theme.Layout.cardPadding + 8)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.1), radius: 16, x: 0, y: 6)
        )
        .padding(.top, Theme.Spacing.sm)
    }

    // MARK: - Translation Section

    private func translationSection(_ entry: VocabularyEntry) -> some View {
        VStack(spacing: Theme.Spacing.md) {
            sectionTitle("अनुवाद", subtitle: "Translation")

            VStack(spacing: Theme.Spacing.sm) {
                // Hindi translation — large
                Text(entry.hindiTranslation)
                    .font(.system(size: 32, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Colors.textPrimary)
                    .frame(maxWidth: .infinity)

                // Hindi transliteration
                Text(entry.hindiTransliteration)
                    .font(Theme.Typography.headline)
                    .foregroundStyle(Theme.Colors.primary)

                // Hindi pronunciation guide (if available)
                if let guide = entry.hindiPronunciationGuide, !guide.isEmpty {
                    Text(guide)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                        .italic()
                }
            }
            .padding(Theme.Layout.cardPadding)
            .frame(maxWidth: .infinity)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(Theme.Colors.surface)
                    .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
            )
        }
    }

    // MARK: - Pronunciation Section

    @ViewBuilder
    private func pronunciationSection(_ entry: VocabularyEntry) -> some View {
        let hasIpa = entry.phoneticIpa != nil && !entry.phoneticIpa!.isEmpty
        let hasSimple = entry.phoneticSimple != nil && !entry.phoneticSimple!.isEmpty

        if hasIpa || hasSimple {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("उच्चारण", subtitle: "Pronunciation")

                VStack(spacing: Theme.Spacing.md) {
                    if let ipa = entry.phoneticIpa, !ipa.isEmpty {
                        HStack {
                            Text("IPA")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(Theme.Colors.textSecondary)
                                .frame(width: 40, alignment: .leading)

                            Text(ipa)
                                .font(.system(size: 20, weight: .medium, design: .monospaced))
                                .foregroundStyle(Theme.Colors.textPrimary)

                            Spacer()
                        }
                    }

                    if let simple = entry.phoneticSimple, !simple.isEmpty {
                        HStack {
                            Text("Easy")
                                .font(.system(size: 12, weight: .bold, design: .rounded))
                                .foregroundStyle(Theme.Colors.textSecondary)
                                .frame(width: 40, alignment: .leading)

                            Text(simple)
                                .font(.system(size: 18, weight: .regular, design: .rounded))
                                .foregroundStyle(Theme.Colors.primary)

                            Spacer()
                        }
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .frame(maxWidth: .infinity)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )
            }
        }
    }

    // MARK: - Example Sentences

    @ViewBuilder
    private func exampleSentencesSection(_ entry: VocabularyEntry) -> some View {
        if !entry.exampleSentences.isEmpty {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("उदाहरण वाक्य", subtitle: "Example Sentences")

                VStack(spacing: Theme.Spacing.sm) {
                    ForEach(Array(entry.exampleSentences.enumerated()), id: \.offset) { index, sentence in
                        exampleSentenceRow(sentence, index: index + 1)

                        if index < entry.exampleSentences.count - 1 {
                            Divider()
                                .padding(.horizontal, Theme.Spacing.sm)
                        }
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )
            }
        }
    }

    private func exampleSentenceRow(_ sentence: ExampleSentence, index: Int) -> some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
            HStack(alignment: .top, spacing: Theme.Spacing.sm) {
                Text("\(index)")
                    .font(.system(size: 13, weight: .bold, design: .rounded))
                    .foregroundStyle(Theme.Colors.primary)
                    .frame(width: 24, height: 24)
                    .background(
                        Circle()
                            .fill(Theme.Colors.primary.opacity(0.12))
                    )

                VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                    // English sentence
                    Text(sentence.en)
                        .font(Theme.Typography.body)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    // Hindi sentence
                    Text(sentence.hi)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)

                    // Transliteration if available
                    if let transliteration = sentence.transliteration, !transliteration.isEmpty {
                        Text(transliteration)
                            .font(Theme.Typography.caption)
                            .foregroundStyle(Theme.Colors.primary.opacity(0.7))
                            .italic()
                    }
                }
            }

            // Audio button for sentence
            if let sentenceAudio = sentence.audio, !sentenceAudio.isEmpty {
                HStack {
                    Spacer()
                    Button {
                        audioService.playAudio(filename: sentenceAudio)
                    } label: {
                        HStack(spacing: Theme.Spacing.xs) {
                            Image(systemName: "speaker.wave.2")
                                .font(.system(size: 14, weight: .medium))
                            Text("सुनें")
                                .font(Theme.Typography.caption)
                        }
                        .foregroundStyle(Theme.Colors.primary)
                        .frame(height: 48)
                        .padding(.horizontal, Theme.Spacing.md)
                        .background(
                            Capsule()
                                .fill(Theme.Colors.primary.opacity(0.08))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.vertical, Theme.Spacing.xs)
    }

    // MARK: - Related Words

    @ViewBuilder
    private func relatedWordsSection(_ entry: VocabularyEntry) -> some View {
        if !entry.relatedWords.isEmpty {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("संबंधित शब्द", subtitle: "Related Words")

                FlowLayout(spacing: Theme.Spacing.sm) {
                    ForEach(entry.relatedWords, id: \.self) { word in
                        relatedWordChip(word)
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )
            }
        }
    }

    private func relatedWordChip(_ word: String) -> some View {
        Group {
            // Check if this word exists in vocabulary for navigation
            if let relatedEntry = contentService.vocabulary.first(where: { $0.englishWord.lowercased() == word.lowercased() }) {
                NavigationLink(value: Route.vocabularyDetail(vocabularyId: relatedEntry.id)) {
                    relatedWordLabel(word, isLinked: true)
                }
                .buttonStyle(.plain)
            } else {
                relatedWordLabel(word, isLinked: false)
            }
        }
    }

    private func relatedWordLabel(_ word: String, isLinked: Bool) -> some View {
        HStack(spacing: Theme.Spacing.xs) {
            Text(word)
                .font(Theme.Typography.callout)
                .foregroundStyle(isLinked ? Theme.Colors.primary : Theme.Colors.textPrimary)

            if isLinked {
                Image(systemName: "arrow.right.circle.fill")
                    .font(.system(size: 12))
                    .foregroundStyle(Theme.Colors.primary.opacity(0.6))
            }
        }
        .padding(.horizontal, Theme.Spacing.md)
        .frame(height: 48)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(isLinked ? Theme.Colors.primary.opacity(0.08) : Theme.Colors.background)
        )
    }

    // MARK: - Collocations

    @ViewBuilder
    private func collocationsSection(_ entry: VocabularyEntry) -> some View {
        if !entry.commonCollocations.isEmpty {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("सामान्य प्रयोग", subtitle: "Common Collocations")

                VStack(alignment: .leading, spacing: Theme.Spacing.sm) {
                    ForEach(entry.commonCollocations, id: \.self) { collocation in
                        HStack(spacing: Theme.Spacing.sm) {
                            Image(systemName: "link")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundStyle(Theme.Colors.primary.opacity(0.6))

                            Text(collocation)
                                .font(Theme.Typography.body)
                                .foregroundStyle(Theme.Colors.textPrimary)

                            Spacer()
                        }
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )
            }
        }
    }

    // MARK: - Cultural Note

    @ViewBuilder
    private func culturalNoteSection(_ entry: VocabularyEntry) -> some View {
        if let note = entry.culturalNote {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("सांस्कृतिक नोट", subtitle: "Cultural Note")

                HStack(alignment: .top, spacing: Theme.Spacing.md) {
                    Image(systemName: "lightbulb.fill")
                        .font(.system(size: 20))
                        .foregroundStyle(Theme.Colors.warning)

                    VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                        if let hi = note.hi {
                            Text(hi)
                                .font(Theme.Typography.body)
                                .foregroundStyle(Theme.Colors.textPrimary)
                        }
                        if let en = note.en {
                            Text(en)
                                .font(Theme.Typography.callout)
                                .foregroundStyle(Theme.Colors.textSecondary)
                        }
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.warning.opacity(0.08))
                        .overlay(
                            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                                .stroke(Theme.Colors.warning.opacity(0.2), lineWidth: 1)
                        )
                )
            }
        }
    }

    // MARK: - SRS Status Section

    @ViewBuilder
    private var srsStatusSection: some View {
        if let progress = vocabProgress {
            VStack(spacing: Theme.Spacing.md) {
                sectionTitle("सीखने की स्थिति", subtitle: "Learning Status")

                VStack(spacing: Theme.Spacing.md) {
                    // Status row
                    HStack {
                        Text("स्थिति (Status)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textSecondary)

                        Spacer()

                        SRSStatusBadge(status: progress.status)
                    }

                    Divider()

                    // Repetitions
                    HStack {
                        Text("दोहराव (Repetitions)")
                            .font(Theme.Typography.body)
                            .foregroundStyle(Theme.Colors.textSecondary)

                        Spacer()

                        Text("\(progress.repetitions)")
                            .font(Theme.Typography.headline)
                            .foregroundStyle(Theme.Colors.textPrimary)
                    }

                    // Next review date
                    if let nextReview = progress.nextReviewDate {
                        Divider()

                        HStack {
                            Text("अगला रिव्यू (Next Review)")
                                .font(Theme.Typography.body)
                                .foregroundStyle(Theme.Colors.textSecondary)

                            Spacer()

                            Text(nextReview, style: .relative)
                                .font(Theme.Typography.callout)
                                .foregroundStyle(nextReview <= Date() ? Theme.Colors.primary : Theme.Colors.textPrimary)
                        }
                    }
                }
                .padding(Theme.Layout.cardPadding)
                .background(
                    RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                        .fill(Theme.Colors.surface)
                        .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
                )
            }
        }
    }

    // MARK: - Reusable Components

    private func sectionTitle(_ hindi: String, subtitle: String) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 2) {
                Text(hindi)
                    .font(Theme.Typography.headline)
                    .foregroundStyle(Theme.Colors.textPrimary)

                Text(subtitle)
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
            Spacer()
        }
    }

    private func partOfSpeechBadge(_ pos: String) -> some View {
        Text(pos)
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(Theme.Colors.primary)
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.xs + 2)
            .background(
                Capsule()
                    .fill(Theme.Colors.primary.opacity(0.12))
            )
    }

    private func cefrBadge(_ level: String) -> some View {
        Text(level)
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(Theme.Colors.secondary)
            .padding(.horizontal, Theme.Spacing.md)
            .padding(.vertical, Theme.Spacing.xs + 2)
            .background(
                Capsule()
                    .fill(Theme.Colors.secondary.opacity(0.1))
            )
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: "book.closed")
                .font(.system(size: 48))
                .foregroundStyle(Theme.Colors.primary.opacity(0.3))

            Text("शब्द नहीं मिला")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Word not found")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}

// MARK: - SRS Status Badge

private struct SRSStatusBadge: View {
    let status: VocabularyStatus

    var body: some View {
        HStack(spacing: Theme.Spacing.xs) {
            Circle()
                .fill(statusColor)
                .frame(width: 10, height: 10)

            Text(statusLabel)
                .font(.system(size: 14, weight: .semibold, design: .rounded))
                .foregroundStyle(statusColor)
        }
        .padding(.horizontal, Theme.Spacing.md)
        .padding(.vertical, Theme.Spacing.sm)
        .background(
            Capsule()
                .fill(statusColor.opacity(0.12))
        )
    }

    private var statusColor: Color {
        switch status {
        case .new: return Theme.Colors.textSecondary
        case .learning: return Theme.Colors.warning
        case .learned: return Theme.Colors.success.opacity(0.8)
        case .mastered: return Theme.Colors.success
        }
    }

    private var statusLabel: String {
        switch status {
        case .new: return "नया (New)"
        case .learning: return "सीख रहे (Learning)"
        case .learned: return "सीख लिया (Learned)"
        case .mastered: return "माहिर (Mastered)"
        }
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        VocabularyDetailView(vocabularyId: "vocab_hello")
    }
    .environment(ContentService())
    .environment(AudioService())
    .environment(ProgressService(modelContext: try! previewDetailModelContext()))
}

@MainActor
private func previewDetailModelContext() throws -> SwiftData.ModelContext {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try ModelContainer(
        for: VocabularyProgress.self,
        configurations: config
    )
    return container.mainContext
}
