import AVFoundation

/// Facade managing all audio functionality: playback, recording, TTS, and STT.
@Observable
final class AudioService {
    let player = AudioPlayer()
    let recorder = AudioRecorder()
    let tts = TTSService()
    let stt = STTService()

    private(set) var currentSpeed: Float = AppConfig.defaultAudioSpeed

    // MARK: - Playback

    /// Play a bundled audio file. Falls back to TTS if file not found.
    func playAudio(filename: String?, englishText: String? = nil) {
        if let filename, !filename.isEmpty {
            player.play(filename: filename, speed: currentSpeed)
        } else if let text = englishText, !text.isEmpty {
            tts.speakEnglish(text, speed: currentSpeed)
        }
    }

    /// Play Hindi TTS for given text.
    func playHindi(_ text: String) {
        tts.speakHindi(text, speed: currentSpeed)
    }

    /// Stop all playback.
    func stopPlayback() {
        player.stop()
        tts.stop()
    }

    // MARK: - Recording + STT

    /// Start recording audio and streaming to Deepgram for real-time STT.
    func startListening() async -> Bool {
        let hasPermission = await AudioRecorder.checkPermission()
        guard hasPermission else { return false }

        stt.connect()
        recorder.startRecording()
        return true
    }

    /// Stop recording, finalize STT, and return the transcript.
    func stopListening() -> (transcript: String, confidence: Double) {
        let _ = recorder.stopRecording()
        stt.disconnect()
        return (stt.transcript, stt.confidence)
    }

    // MARK: - Speed Control

    func setSpeed(_ speed: Float) {
        currentSpeed = speed
        player.setSpeed(speed)
    }

    func cycleSpeed() {
        switch currentSpeed {
        case AppConfig.defaultAudioSpeed:
            setSpeed(AppConfig.slowAudioSpeed)
        case AppConfig.slowAudioSpeed:
            setSpeed(AppConfig.slowerAudioSpeed)
        default:
            setSpeed(AppConfig.defaultAudioSpeed)
        }
    }

    var speedLabel: String {
        switch currentSpeed {
        case AppConfig.slowerAudioSpeed: return "0.5x"
        case AppConfig.slowAudioSpeed: return "0.75x"
        default: return "1x"
        }
    }
}
