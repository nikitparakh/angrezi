import SwiftUI

struct ListenRepeatActivityView: View {
    let activity: Activity
    let onComplete: (ActivityScore) -> Void

    @Environment(AudioService.self) private var audioService
    @State private var hasListened = false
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

            // Audio play button - uses TTS fallback if no bundled audio
            AudioPlayButton(
                audioFile: activity.content.audioUrl ?? activity.content.audio,
                englishText: displayText,
                size: 80
            )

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
                STTResultBanner(
                    transcript: transcript,
                    confidence: confidence,
                    expectedText: displayText
                )
            }

            // Record button
            RecordButton(isRecording: isRecording) {
                guard !showResult else { return }
                toggleRecording()
            }
        }
        .padding(Theme.Spacing.md)
        .background(Theme.Colors.background.ignoresSafeArea())
    }

    private func toggleRecording() {
        if isRecording {
            // Stop recording
            let result = audioService.stopListening()
            isRecording = false
            transcript = result.transcript
            confidence = result.confidence

            withAnimation { showResult = true }

            // If Deepgram isn't configured, simulate success
            if AppConfig.deepgramAPIKey.isEmpty {
                transcript = displayText
                confidence = 0.85
            }

            let isCorrect = confidence >= 0.6 || AppConfig.deepgramAPIKey.isEmpty
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                onComplete(ActivityScore(
                    isCorrect: isCorrect,
                    pointsEarned: isCorrect ? activity.points : Int(Double(activity.points) * confidence),
                    maxPoints: activity.points,
                    feedback: isCorrect
                        ? (activity.feedback?.correct?.displayHindi ?? "बहुत अच्छा उच्चारण!")
                        : (activity.feedback?.incorrect?.displayHindi ?? "फिर से कोशिश करें")
                ))
            }
        } else {
            // Start recording
            Task {
                let granted = await audioService.startListening()
                if granted {
                    isRecording = true
                }
            }
        }
    }
}

// MARK: - STT Result Banner

private struct STTResultBanner: View {
    let transcript: String
    let confidence: Double
    let expectedText: String

    private var isGood: Bool { confidence >= 0.6 }

    var body: some View {
        VStack(spacing: Theme.Spacing.sm) {
            HStack(spacing: Theme.Spacing.sm) {
                Image(systemName: isGood ? "checkmark.circle.fill" : "arrow.counterclockwise.circle.fill")
                    .foregroundStyle(isGood ? Theme.Colors.success : Theme.Colors.warning)
                Text(isGood ? "बहुत अच्छा! (Great!)" : "फिर से कोशिश करें (Try again)")
                    .font(Theme.Typography.headline)
                    .foregroundStyle(isGood ? Theme.Colors.success : Theme.Colors.warning)
            }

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
