import SwiftUI

struct VoiceCompareActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @Environment(AudioService.self) private var audioService
    @State private var isRecording = false
    @State private var showResult = false
    @State private var transcript = ""
    @State private var confidence: Double = 0

    private var displayText: String {
        activity.content.displayTextEn ?? activity.content.audioText ?? ""
    }

    private var phonetic: String {
        activity.content.transliteration ?? activity.content.phoneticHint ?? ""
    }

    private var hindiText: String {
        activity.content.displayTextHi ?? ""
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
                    englishText: displayText,
                    size: 72
                )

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
                VoiceResultView(confidence: confidence, transcript: transcript)
            }

            // Record section
            VStack(spacing: Theme.Spacing.sm) {
                Text("अब आप बोलें (Your turn)")
                    .font(Theme.Typography.callout)
                    .foregroundStyle(Theme.Colors.textSecondary)

                RecordButton(isRecording: isRecording) {
                    guard !showResult else { return }
                    toggleRecording()
                }
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func toggleRecording() {
        if isRecording {
            let result = audioService.stopListening()
            isRecording = false
            transcript = result.transcript
            confidence = result.confidence

            // Mock when Deepgram not configured
            if AppConfig.deepgramAPIKey.isEmpty {
                transcript = displayText
                confidence = 0.85
            }

            withAnimation { showResult = true }

            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                onComplete(ActivityScore(
                    isCorrect: true,
                    pointsEarned: activity.points,
                    maxPoints: activity.points,
                    feedback: activity.feedback?.correct?.displayHindi ?? "अच्छा उच्चारण!"
                ))
            }
        } else {
            Task {
                let granted = await audioService.startListening()
                if granted {
                    isRecording = true
                }
            }
        }
    }
}

// MARK: - Voice Result

private struct VoiceResultView: View {
    let confidence: Double
    let transcript: String

    private var isGood: Bool { confidence >= 0.6 }

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            Image(systemName: "waveform.circle.fill")
                .font(.system(size: 40))
                .foregroundStyle(isGood ? Theme.Colors.success : Theme.Colors.warning)

            Text(isGood ? "अच्छा उच्चारण! (Good pronunciation!)" : "और अभ्यास करें (Keep practicing!)")
                .font(Theme.Typography.headline)
                .foregroundStyle(isGood ? Theme.Colors.success : Theme.Colors.warning)

            if !transcript.isEmpty {
                Text("आपने कहा: \"\(transcript)\"")
                    .font(Theme.Typography.caption)
                    .foregroundStyle(Theme.Colors.textSecondary)
            }
        }
        .padding(Theme.Spacing.md)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: Theme.Layout.cornerRadius)
                .fill((isGood ? Theme.Colors.success : Theme.Colors.warning).opacity(0.12))
        )
        .transition(.scale.combined(with: .opacity))
    }
}
