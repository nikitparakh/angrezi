import SwiftUI
import SwiftData

struct VocabularyBrowserView: View {
    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService

    @State private var searchText = ""
    @State private var selectedCategory: String? = nil

    // MARK: - Computed Properties

    private var allCategories: [String] {
        let cats = Set(contentService.vocabulary.flatMap(\.categories))
        return cats.sorted()
    }

    private var filteredVocabulary: [VocabularyEntry] {
        var entries = contentService.vocabulary

        // Filter by category
        if let category = selectedCategory {
            entries = entries.filter { $0.categories.contains(category) }
        }

        // Filter by search text
        if !searchText.isEmpty {
            let query = searchText.lowercased()
            entries = entries.filter { entry in
                entry.englishWord.lowercased().contains(query) ||
                entry.hindiTranslation.contains(query) ||
                entry.hindiTransliteration.lowercased().contains(query)
            }
        }

        return entries
    }

    private var groupedVocabulary: [(String, [VocabularyEntry])] {
        let dict = Dictionary(grouping: filteredVocabulary) { entry in
            entry.categories.first ?? "Other"
        }
        return dict.sorted { $0.key < $1.key }
    }

    // MARK: - Body

    var body: some View {
        ScrollView {
            VStack(spacing: Theme.Spacing.md) {
                headerSection
                searchBar
                categoryChips
                vocabularyList
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.bottom, Theme.Spacing.xl)
        }
        .background(Theme.Colors.background)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            if contentService.vocabulary.isEmpty {
                contentService.loadVocabulary()
            }
        }
    }

    // MARK: - Header

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
            Text("शब्दकोश")
                .font(Theme.Typography.largeTitle)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("Vocabulary Browser")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.top, Theme.Spacing.sm)
        .padding(.bottom, Theme.Spacing.xs)
    }

    // MARK: - Search Bar

    private var searchBar: some View {
        HStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(Theme.Colors.textSecondary)

            TextField("शब्द खोजें (Search words)...", text: $searchText)
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textPrimary)
                .autocorrectionDisabled()

            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .font(.system(size: 18))
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
                .buttonStyle(.plain)
                .frame(minWidth: 48, minHeight: 48)
            }
        }
        .padding(.horizontal, Theme.Spacing.md)
        .frame(height: 52)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 2)
        )
    }

    // MARK: - Category Chips

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: Theme.Spacing.sm) {
                // "All" chip
                CategoryChip(
                    title: "सभी (All)",
                    isSelected: selectedCategory == nil
                ) {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                        selectedCategory = nil
                    }
                }

                ForEach(allCategories, id: \.self) { category in
                    CategoryChip(
                        title: category.capitalized,
                        isSelected: selectedCategory == category
                    ) {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                            selectedCategory = selectedCategory == category ? nil : category
                        }
                    }
                }
            }
            .padding(.vertical, Theme.Spacing.xs)
        }
    }

    // MARK: - Vocabulary List

    @ViewBuilder
    private var vocabularyList: some View {
        if filteredVocabulary.isEmpty {
            emptyState
        } else {
            LazyVStack(spacing: Theme.Spacing.lg, pinnedViews: .sectionHeaders) {
                ForEach(groupedVocabulary, id: \.0) { category, entries in
                    Section {
                        ForEach(entries) { entry in
                            NavigationLink(value: Route.vocabularyDetail(vocabularyId: entry.id)) {
                                VocabularyCardView(
                                    entry: entry,
                                    status: progressService.vocabularyProgress(for: entry.id).status
                                )
                            }
                            .buttonStyle(.plain)
                        }
                    } header: {
                        sectionHeader(for: category, count: entries.count)
                    }
                }
            }
        }
    }

    // MARK: - Section Header

    private func sectionHeader(for category: String, count: Int) -> some View {
        HStack {
            Text(category.capitalized)
                .font(Theme.Typography.headline)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("(\(count))")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)

            Spacer()
        }
        .padding(.vertical, Theme.Spacing.sm)
        .padding(.horizontal, Theme.Spacing.xs)
        .background(Theme.Colors.background)
    }

    // MARK: - Empty State

    private var emptyState: some View {
        VStack(spacing: Theme.Spacing.md) {
            Image(systemName: "text.magnifyingglass")
                .font(.system(size: 48))
                .foregroundStyle(Theme.Colors.primary.opacity(0.3))

            Text("कोई शब्द नहीं मिला")
                .font(Theme.Typography.title2)
                .foregroundStyle(Theme.Colors.textPrimary)

            Text("No words found. Try a different search.")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, Theme.Spacing.xxl)
    }
}

// MARK: - Category Chip

private struct CategoryChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(Theme.Typography.caption)
                .fontWeight(isSelected ? .semibold : .regular)
                .foregroundStyle(isSelected ? .white : Theme.Colors.textPrimary)
                .padding(.horizontal, Theme.Spacing.md)
                .frame(height: 48)
                .background(
                    Capsule()
                        .fill(isSelected ? Theme.Colors.primary : Theme.Colors.surface)
                        .shadow(color: .black.opacity(isSelected ? 0 : 0.06), radius: 4, x: 0, y: 2)
                )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Vocabulary Card View

private struct VocabularyCardView: View {
    let entry: VocabularyEntry
    let status: VocabularyStatus

    var body: some View {
        HStack(spacing: Theme.Spacing.md) {
            // Status indicator
            statusIndicator

            // Word content
            VStack(alignment: .leading, spacing: Theme.Spacing.xs) {
                HStack(alignment: .firstTextBaseline, spacing: Theme.Spacing.sm) {
                    Text(entry.englishWord)
                        .font(Theme.Typography.headline)
                        .foregroundStyle(Theme.Colors.textPrimary)

                    partOfSpeechBadge
                }

                Text(entry.hindiTranslation)
                    .font(.system(size: 15, weight: .medium, design: .rounded))
                    .foregroundStyle(Theme.Colors.textSecondary)

                Text(entry.hindiTransliteration)
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.primary.opacity(0.8))
            }

            Spacer()

            // CEFR level
            Text(entry.cefrLevel)
                .font(.system(size: 11, weight: .semibold, design: .rounded))
                .foregroundStyle(Theme.Colors.textSecondary)
                .padding(.horizontal, Theme.Spacing.sm)
                .padding(.vertical, Theme.Spacing.xs)
                .background(
                    Capsule()
                        .fill(Theme.Colors.background)
                )

            Image(systemName: "chevron.right")
                .font(.system(size: 14, weight: .medium))
                .foregroundStyle(Theme.Colors.textSecondary.opacity(0.5))
        }
        .padding(Theme.Layout.cardPadding)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.surface)
                .shadow(color: .black.opacity(0.08), radius: 12, x: 0, y: 4)
        )
    }

    // MARK: - Status Indicator

    private var statusIndicator: some View {
        Circle()
            .fill(statusColor)
            .frame(width: 10, height: 10)
    }

    private var statusColor: Color {
        switch status {
        case .new:
            return Theme.Colors.textSecondary.opacity(0.3)
        case .learning:
            return Theme.Colors.warning
        case .learned:
            return Theme.Colors.success.opacity(0.7)
        case .mastered:
            return Theme.Colors.success
        }
    }

    // MARK: - Part of Speech Badge

    private var partOfSpeechBadge: some View {
        Text(entry.partOfSpeech)
            .font(.system(size: 11, weight: .medium, design: .rounded))
            .foregroundStyle(Theme.Colors.primary)
            .padding(.horizontal, Theme.Spacing.sm)
            .padding(.vertical, 2)
            .background(
                Capsule()
                    .fill(Theme.Colors.primary.opacity(0.12))
            )
    }
}

// MARK: - Preview

#Preview {
    NavigationStack {
        VocabularyBrowserView()
    }
    .environment(ContentService())
    .environment(ProgressService(modelContext: try! previewModelContext()))
}

@MainActor
private func previewModelContext() throws -> SwiftData.ModelContext {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try ModelContainer(
        for: VocabularyProgress.self,
        configurations: config
    )
    return container.mainContext
}
