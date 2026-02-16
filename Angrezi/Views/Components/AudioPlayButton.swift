import SwiftUI

struct AudioPlayButton: View {
    let audioFile: String?
    var size: CGFloat = 48
    @State private var isPlaying = false

    var body: some View {
        Button {
            // Phase 3: Wire to AudioService
            withAnimation(.spring(duration: 0.3)) {
                isPlaying.toggle()
            }
            // Auto-reset after brief delay
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
                isPlaying = false
            }
        } label: {
            ZStack {
                Circle()
                    .fill(Theme.Colors.primary.opacity(0.12))
                    .frame(width: size, height: size)

                Image(systemName: isPlaying ? "speaker.wave.2.fill" : "speaker.wave.2")
                    .font(.system(size: size * 0.4, weight: .medium))
                    .foregroundStyle(Theme.Colors.primary)
                    .symbolEffect(.bounce, value: isPlaying)
            }
        }
        .buttonStyle(.plain)
        .disabled(audioFile == nil)
        .opacity(audioFile == nil ? 0.4 : 1)
    }
}

#Preview {
    HStack(spacing: 16) {
        AudioPlayButton(audioFile: "test.mp3")
        AudioPlayButton(audioFile: nil)
        AudioPlayButton(audioFile: "test.mp3", size: 36)
    }
}
