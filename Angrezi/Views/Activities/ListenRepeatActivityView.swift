import SwiftUI

struct ListenRepeatActivityView: View {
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

            // Audio play button
            AudioPlayButton(audioFile: activity.content.audioUrl ?? activity.content.audio, size: 80)
                .onTapGesture { hasListened = true }

            Text("सुनने के लिए टैप करें")
                .font(Theme.Typography.caption)
                .foregroundStyle(Theme.Colors.textSecondary)

            // Display text
            VStack(spacing: Theme.Spacing.sm) {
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

            if showResult {
                ResultBanner()
            }

            // Record button (placeholder)
            RecordButton(isRecording: isRecording) {
                guard !showResult else { return }
                simulateRecording()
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
                    feedback: activity.feedback?.correct?.displayHindi ?? "बहुत अच्छा उच्चारण!"
                ))
            }
        }
    }
}

// MARK: - Record Button

struct RecordButton: View {
    let isRecording: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: Theme.Spacing.sm) {
                Image(systemName: isRecording ? "mic.fill" : "mic")
                    .font(.system(size: 22, weight: .semibold))
                Text(isRecording ? "सुन रहे हैं..." : "बोलें (Speak)")
                    .font(Theme.Typography.headline)
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .frame(height: Theme.Layout.buttonHeight)
            .background(
                RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                    .fill(isRecording ? Theme.Colors.warning : Theme.Colors.primary)
            )
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Result Banner

private struct ResultBanner: View {
    var body: some View {
        HStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "checkmark.circle.fill")
                .foregroundStyle(Theme.Colors.success)
            Text("बहुत अच्छा! (Great!)")
                .font(Theme.Typography.headline)
                .foregroundStyle(Theme.Colors.success)
        }
        .padding(Theme.Spacing.md)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill(Theme.Colors.success.opacity(0.12))
        )
    }
}
