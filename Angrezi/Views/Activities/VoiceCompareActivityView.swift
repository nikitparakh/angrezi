import SwiftUI

struct VoiceCompareActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @State private var hasListened = false
    @State private var isRecording = false
    @State private var showResult = false

    private var displayText: String {
        activity.content.displayText ?? activity.content.question ?? ""
    }

    private var phonetic: String {
        activity.content.phonetic ?? ""
    }

    private var hindiText: String {
        activity.content.hindiEquivalent ?? ""
    }

    var body: some View {
        VStack(spacing: Theme.Spacing.lg) {
            InstructionHeader(text: activity.instructionHi)

            Spacer()

            // Reference section
            VStack(spacing: Theme.Spacing.md) {
                Text("सुनें (Listen)")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)

                AudioPlayButton(
                    audioFile: activity.content.referenceAudio ?? activity.content.audioUrl ?? activity.content.audio,
                    size: 72
                )

                // Display text
                Text(displayText)
                    .font(Theme.Typography.largeTitle)
                    .foregroundStyle(Theme.Colors.textPrimary)

                if !phonetic.isEmpty {
                    Text(phonetic)
                        .font(Theme.Typography.callout)
                        .foregroundStyle(Theme.Colors.textSecondary)
                }

                if !hindiText.isEmpty {
                    Text(hindiText)
                        .font(Theme.Typography.title2)
                        .foregroundStyle(Theme.Colors.primary)
                }
            }
            .multilineTextAlignment(.center)
            .padding(Theme.Spacing.md)

            Spacer()

            // Result
            if showResult {
                VoiceResultView()
            }

            // Record section
            VStack(spacing: Theme.Spacing.sm) {
                Text("अब आप बोलें (Your turn)")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)

                RecordButton(isRecording: isRecording) {
                    guard !showResult else { return }
                    simulateRecording()
                }
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func simulateRecording() {
        isRecording = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isRecording = false
            withAnimation { showResult = true }
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                onComplete(ActivityScore(
                    isCorrect: true,
                    pointsEarned: activity.points,
                    maxPoints: activity.points,
                    feedback: activity.feedback?.correct?.displayHindi ?? "अच्छा उच्चारण!"
                ))
            }
        }
    }
}

// MARK: - Voice Result

private struct VoiceResultView: View {
    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(Theme.Colors.success)

            Text("अच्छा उच्चारण! (Good pronunciation!)")
                .font(Theme.Typography.headline)
                .foregroundStyle(Theme.Colors.success)
        }
        .padding(Theme.Spacing.md)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.success.opacity(0.12))
        )
        .transition(.scale.combined(with: .opacity))
    }
}
