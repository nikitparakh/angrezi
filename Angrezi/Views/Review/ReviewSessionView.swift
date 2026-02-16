import SwiftUI
import SwiftData

struct ReviewSessionView: View {
    @Environment(ContentService.self) private var contentService
    @Environment(\.modelContext) private var modelContext
    @Environment(AppRouter.self) private var router

    @State private var scheduler: ReviewScheduler?
    @State private var dueItems: [VocabularyProgress] = []
    @State private var currentIndex = 0
    @State private var reviewedCount = 0
    @State private var isComplete = false

    private var remainingCount: Int {
        max(dueItems.count - currentIndex, 0)
    }

    private var progress: Double {
        guard !dueItems.isEmpty else { return 0 }
        return Double(currentIndex) / Double(dueItems.count)
    }

    var body: some View {
        Group {
            if isComplete {
                ReviewCompleteView(reviewedCount: reviewedCount)
            } else if dueItems.isEmpty {
                emptyStateView
            } else if currentIndex < dueItems.count {
                reviewContent
            } else {
                ReviewCompleteView(reviewedCount: reviewedCount)
            }
        }
        .background(Theme.Colors.background)
        .navigationTitle("दोहराएं (Review)")
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            if scheduler == nil {
                scheduler = ReviewScheduler(modelContext: modelContext)
            }
            loadDueItems()
        }
    }

    // MARK: - Empty State

    private var emptyStateView: some View {
        VStack(spacing: Theme.Spacing.lg) {
            Image(systemName: "checkmark.seal.fill")
                .font(.system(size: 60))
                .foregroundStyle(Theme.Colors.success)

            Text("कोई शब्द दोहराने के लिए नहीं!")
                .font(Theme.Typography.title)
                .foregroundStyle(Theme.Colors.textPrimary)
                .multilineTextAlignment(.center)

            Text("No words to review!")
                .font(Theme.Typography.body)
                .foregroundStyle(Theme.Colors.textSecondary)

            Text("नए पाठ पूरे करें और शब्द यहां दिखाई देंगे")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
                .multilineTextAlignment(.center)
                .padding(.top, Theme.Spacing.xs)

            LargeButton(
                "घर जाएं (Go Home)",
                icon: "house.fill",
                action: {
                    router.popToRoot()
                }
            )
            .padding(.top, Theme.Spacing.lg)
        }
        .padding(.horizontal, Theme.Layout.screenPadding)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Review Content

    private var reviewContent: some View {
        VStack(spacing: 0) {
            // Progress bar and counts
            VStack(spacing: Theme.Spacing.xs) {
                ProgressBar(
                    progress: progress,
                    height: 8,
                    backgroundColor: Theme.Colors.primary.opacity(0.15),
                    foregroundColor: Theme.Colors.primary
                )

                HStack {
                    Text("\(reviewedCount) पूरे")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.success)

                    Spacer()

                    Text("\(remainingCount) शेष")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.top, Theme.Spacing.sm)

            // Card view
            if let vocabProgress = currentItem,
               let entry = contentService.vocabularyEntry(byId: vocabProgress.vocabularyId) {
                ReviewCardView(entry: entry) { quality in
                    scheduler?.reviewItem(vocabProgress, quality: quality)
                    reviewedCount += 1

                    withAnimation(.easeInOut(duration: 0.3)) {
                        if currentIndex + 1 >= dueItems.count {
                            isComplete = true
                        } else {
                            currentIndex += 1
                        }
                    }
                }
                .padding(.horizontal, Theme.Layout.screenPadding)
                .padding(.top, Theme.Spacing.md)
                .id(vocabProgress.vocabularyId) // Reset card state on advance
            }

            Spacer()
        }
    }

    // MARK: - Helpers

    private var currentItem: VocabularyProgress? {
        guard currentIndex < dueItems.count else { return nil }
        return dueItems[currentIndex]
    }

    private func loadDueItems() {
        guard let scheduler else { return }
        dueItems = scheduler.dueItems(limit: 50)
        currentIndex = 0
        reviewedCount = 0
        isComplete = false
    }
}
