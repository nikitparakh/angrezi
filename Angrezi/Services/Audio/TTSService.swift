import AVFoundation

@Observable
final class TTSService: NSObject {
    private let synthesizer = AVSpeechSynthesizer()
    private(set) var isSpeaking = false

    override init() {
        super.init()
        synthesizer.delegate = self
    }

    /// Speak English text using the system TTS engine.
    /// Prefers en-IN (Indian English) voice for familiarity.
    func speakEnglish(_ text: String, speed: Float = AppConfig.defaultAudioSpeed) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "en-IN")
            ?? AVSpeechSynthesisVoice(language: "en-US")
        utterance.rate = mapSpeedToRate(speed)
        utterance.pitchMultiplier = 1.0
        speak(utterance)
    }

    /// Speak Hindi text using the system TTS engine.
    func speakHindi(_ text: String, speed: Float = AppConfig.defaultAudioSpeed) {
        let utterance = AVSpeechUtterance(string: text)
        utterance.voice = AVSpeechSynthesisVoice(language: "hi-IN")
        utterance.rate = mapSpeedToRate(speed)
        speak(utterance)
    }

    func stop() {
        synthesizer.stopSpeaking(at: .immediate)
        isSpeaking = false
    }

    // MARK: - Private

    private func speak(_ utterance: AVSpeechUtterance) {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)
        } catch {
            print("[TTSService] Audio session error: \(error.localizedDescription)")
        }
        isSpeaking = true
        synthesizer.speak(utterance)
    }

    /// Map our speed settings (0.5, 0.75, 1.0) to AVSpeechUtterance rate (0.0-1.0).
    private func mapSpeedToRate(_ speed: Float) -> Float {
        switch speed {
        case ...0.5: return AVSpeechUtteranceDefaultSpeechRate * 0.5
        case ...0.75: return AVSpeechUtteranceDefaultSpeechRate * 0.75
        default: return AVSpeechUtteranceDefaultSpeechRate
        }
    }
}

extension TTSService: AVSpeechSynthesizerDelegate {
    func speechSynthesizer(_ synthesizer: AVSpeechSynthesizer, didFinish utterance: AVSpeechUtterance) {
        isSpeaking = false
    }
}
