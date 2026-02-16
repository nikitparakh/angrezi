import AVFoundation

@Observable
final class AudioRecorder: NSObject {
    private var audioEngine: AVAudioEngine?
    private var inputNode: AVAudioInputNode?
    private(set) var isRecording = false
    private(set) var audioBuffer: Data?

    /// Start recording audio using AVAudioEngine. Returns Linear16 PCM data via the buffer.
    func startRecording() {
        guard !isRecording else { return }

        let engine = AVAudioEngine()
        let input = engine.inputNode
        let format = input.outputFormat(forBus: 0)

        audioBuffer = Data()

        input.installTap(onBus: 0, bufferSize: 4096, format: format) { [weak self] buffer, _ in
            guard let self else { return }
            let channelData = buffer.floatChannelData?[0]
            let frameLength = Int(buffer.frameLength)

            // Convert Float32 to Int16 (Linear16 PCM for Deepgram)
            var pcmData = Data(capacity: frameLength * 2)
            for i in 0..<frameLength {
                let sample = max(-1.0, min(1.0, channelData?[i] ?? 0))
                var int16Sample = Int16(sample * Float(Int16.max))
                pcmData.append(Data(bytes: &int16Sample, count: 2))
            }
            DispatchQueue.main.async {
                self.audioBuffer?.append(pcmData)
            }
        }

        do {
            try AVAudioSession.sharedInstance().setCategory(.record, mode: .measurement)
            try AVAudioSession.sharedInstance().setActive(true)
            try engine.start()
            audioEngine = engine
            inputNode = input
            isRecording = true
        } catch {
            print("[AudioRecorder] Failed to start recording: \(error.localizedDescription)")
        }
    }

    /// Stop recording and return the collected audio buffer.
    func stopRecording() -> Data? {
        guard isRecording else { return nil }

        inputNode?.removeTap(onBus: 0)
        audioEngine?.stop()
        isRecording = false

        try? AVAudioSession.sharedInstance().setActive(false)
        return audioBuffer
    }

    /// Check microphone permission status.
    static func checkPermission() async -> Bool {
        if AVAudioApplication.shared.recordPermission == .granted {
            return true
        }
        return await AVAudioApplication.requestRecordPermission()
    }
}
