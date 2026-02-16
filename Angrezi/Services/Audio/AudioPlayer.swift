import AVFoundation

@Observable
final class AudioPlayer: NSObject {
    private var player: AVAudioPlayer?
    private(set) var isPlaying = false
    private(set) var currentSpeed: Float = AppConfig.defaultAudioSpeed

    // MARK: - Play from Bundle

    func play(filename: String?, speed: Float? = nil) {
        guard let filename else { return }

        // Try bundle first
        let name = (filename as NSString).deletingPathExtension
        let ext = (filename as NSString).pathExtension.isEmpty ? "mp3" : (filename as NSString).pathExtension

        guard let url = Bundle.main.url(forResource: name, withExtension: ext, subdirectory: "Content/audio") ??
              Bundle.main.url(forResource: name, withExtension: ext) else {
            print("[AudioPlayer] File not found: \(filename)")
            return
        }

        play(url: url, speed: speed)
    }

    // MARK: - Play from URL

    func play(url: URL, speed: Float? = nil) {
        stop()
        do {
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            try AVAudioSession.sharedInstance().setActive(true)

            player = try AVAudioPlayer(contentsOf: url)
            player?.delegate = self
            player?.enableRate = true
            player?.rate = speed ?? currentSpeed
            player?.prepareToPlay()
            player?.play()
            isPlaying = true
        } catch {
            print("[AudioPlayer] Playback error: \(error.localizedDescription)")
        }
    }

    // MARK: - Controls

    func stop() {
        player?.stop()
        isPlaying = false
    }

    func pause() {
        player?.pause()
        isPlaying = false
    }

    func resume() {
        player?.play()
        isPlaying = true
    }

    func setSpeed(_ speed: Float) {
        currentSpeed = speed
        player?.rate = speed
    }
}

// MARK: - AVAudioPlayerDelegate

extension AudioPlayer: AVAudioPlayerDelegate {
    func audioPlayerDidFinishPlaying(_ player: AVAudioPlayer, successfully flag: Bool) {
        isPlaying = false
    }
}
