import SwiftUI

struct LessonPlayerView: View {
    let courseId: String
    let moduleId: String
    let lessonId: String

    @Environment(ContentService.self) private var contentService
    @Environment(ProgressService.self) private var progressService
    @Environment(StreakService.self) private var streakService
    @Environment(AppRouter.self) private var router

    @State private var viewModel: LessonPlayerViewModel?
    @State private var showIntro = true
    @State private var showFeedback = false
    @State private var lastScore: ActivityScore?

    var body: some View {
        Group {
            if showIntro {
                introContent
            } else if let vm = viewModel, vm.isComplete {
                LessonCompleteView(
                    correctCount: vm.correctCount,
                    totalCount: vm.totalActivities,
                    xpEarned: vm.xpEarned,
                    lessonTitle: vm.sequencer?.lesson.titleHi ?? ""
                )
            } else if let vm = viewModel, let activity = vm.currentActivity {
                activityContent(viewModel: vm, activity: activity)
            } else {
                loadingContent
            }
        }
        .navigationBarBackButtonHidden(showIntro == false)
        .toolbar {
            if !showIntro, viewModel?.isComplete != true {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        showIntro = true
                    } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundStyle(Theme.Colors.textSecondary)
                            .frame(width: 48, height: 48)
                    }
                }
            }
        }
        .onAppear {
            if viewModel == nil {
                let vm = LessonPlayerViewModel(
                    courseId: courseId,
                    moduleId: moduleId,
                    lessonId: lessonId,
                    contentService: contentService,
                    progressService: progressService,
                    streakService: streakService
                )
                viewModel = vm
                vm.loadLesson()
            }
        }
    }

    // MARK: - Intro

    @ViewBuilder
    private var introContent: some View {
        if let lesson = viewModel?.sequencer?.lesson {
            LessonIntroView(lesson: lesson) {
                withAnimation(.easeInOut(duration: 0.3)) {
                    showIntro = false
                }
            }
        } else {
            loadingContent
        }
    }

    // MARK: - Activity

    private func activityContent(viewModel: LessonPlayerViewModel, activity: Activity) -> some View {
        VStack(spacing: 0) {
            // Progress bar at top
            VStack(spacing: Theme.Spacing.xs) {
                ProgressBar(
                    progress: viewModel.progress,
                    height: 8,
                    backgroundColor: Theme.Colors.primary.opacity(0.15),
                    foregroundColor: Theme.Colors.primary
                )

                // Progress label
                HStack {
                    Text("\(viewModel.correctCount)/\(viewModel.totalActivities)")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.textSecondary)

                    Spacer()

                    Text("+\(viewModel.xpEarned) XP")
                        .font(Theme.Typography.caption)
                        .foregroundStyle(Theme.Colors.warning)
                }
            }
            .padding(.horizontal, Theme.Layout.screenPadding)
            .padding(.top, Theme.Spacing.sm)

            // Activity view from registry
            ActivityTypeRegistry.view(for: activity) { score in
                lastScore = score
                withAnimation(.spring(duration: 0.3)) {
                    showFeedback = true
                }
                viewModel.handleActivityComplete(score)

                // Auto-dismiss feedback after 1.5s
                DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                    withAnimation(.easeOut(duration: 0.3)) {
                        showFeedback = false
                        lastScore = nil
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(Theme.Colors.background)
        .overlay {
            if showFeedback, let score = lastScore {
                LessonFeedbackOverlay(score: score)
                    .transition(.opacity.combined(with: .scale(scale: 0.9)))
            }
        }
    }

    // MARK: - Loading

    private var loadingContent: some View {
        VStack(spacing: Theme.Spacing.md) {
            ProgressView()
                .tint(Theme.Colors.primary)

            Text("लोड हो रहा है...")
                .font(Theme.Typography.callout)
                .foregroundStyle(Theme.Colors.textSecondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Theme.Colors.background)
    }
}

// MARK: - Feedback Overlay

private struct LessonFeedbackOverlay: View {
    let score: ActivityScore

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Image(systemName: score.isCorrect ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 48))
                .foregroundStyle(score.isCorrect ? Theme.Colors.success : Theme.Colors.error)

            Text(score.feedback)
                .font(Theme.Typography.headline)
                .foregroundStyle(score.isCorrect ? Theme.Colors.success : Theme.Colors.error)
                .multilineTextAlignment(.center)

            if score.isCorrect {
                Text("+\(score.pointsEarned) XP")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.warning)
            }
        }
        .padding(Theme.Spacing.lg)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(.ultraThinMaterial)
        )
        .shadow(color: .black.opacity(0.1), radius: 20, x: 0, y: 8)
    }
}
