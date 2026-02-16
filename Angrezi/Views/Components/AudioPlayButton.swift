import SwiftUI

struct AudioPlayButton: View {
    let audioFile: String?
    var englishText: String?
    var size: CGFloat = 48

    @Environment(AudioService.self) private var audioService

    var body: some View {
        Button {
            audioService.playAudio(filename: audioFile, englishText: englishText)
        } label: {
            ZStack {
                Circle()
                    .fill(Theme.Colors.primary.opacity(0.12))
                    .frame(width: size, height: size)

                Image(systemName: audioService.player.isPlaying ? "speaker.wave.2.fill" : "speaker.wave.2")
                    .font(.system(size: size * 0.4, weight: .medium))
                    .foregroundStyle(Theme.Colors.primary)
                    .symbolEffect(.bounce, value: audioService.player.isPlaying)
            }
        }
        .buttonStyle(.plain)
        .disabled(audioFile == nil && englishText == nil)
        .opacity((audioFile == nil && englishText == nil) ? 0.4 : 1)
    }
}

#Preview {
    HStack(spacing: 16) {
        AudioPlayButton(audioFile: "test.mp3")
        AudioPlayButton(audioFile: nil, englishText: "Hello")
        AudioPlayButton(audioFile: nil)
    }
    .environment(AudioService())
}
