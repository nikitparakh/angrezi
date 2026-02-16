import Foundation

/// Speech-to-text service using Deepgram Nova-3 via WebSocket.
/// Uses URLSessionWebSocketTask (no external dependency needed).
@Observable
final class STTService {
    private var webSocketTask: URLSessionWebSocketTask?
    private var urlSession: URLSession?
    private(set) var transcript = ""
    private(set) var confidence: Double = 0
    private(set) var isConnected = false
    private(set) var error: String?

    // MARK: - Connect

    /// Open a WebSocket connection to Deepgram for streaming STT.
    func connect() {
        guard !AppConfig.deepgramAPIKey.isEmpty else {
            error = "Deepgram API key not configured"
            return
        }

        let urlString = "wss://api.deepgram.com/v1/listen?model=nova-3&language=en-IN&punctuate=true&interim_results=true"
        guard let url = URL(string: urlString) else { return }

        var request = URLRequest(url: url)
        request.setValue("Token \(AppConfig.deepgramAPIKey)", forHTTPHeaderField: "Authorization")

        let session = URLSession(configuration: .default)
        let task = session.webSocketTask(with: request)
        task.resume()

        webSocketTask = task
        urlSession = session
        isConnected = true
        transcript = ""
        confidence = 0

        receiveMessages()
    }

    // MARK: - Send Audio

    /// Send a chunk of Linear16 PCM audio data to Deepgram.
    func sendAudio(_ data: Data) {
        guard isConnected, let task = webSocketTask else { return }
        task.send(.data(data)) { [weak self] error in
            if let error {
                DispatchQueue.main.async {
                    self?.error = error.localizedDescription
                }
            }
        }
    }

    // MARK: - Disconnect

    func disconnect() {
        // Send empty byte to signal end of audio
        webSocketTask?.send(.data(Data())) { _ in }
        webSocketTask?.cancel(with: .normalClosure, reason: nil)
        webSocketTask = nil
        urlSession = nil
        isConnected = false
    }

    // MARK: - Private

    private func receiveMessages() {
        webSocketTask?.receive { [weak self] result in
            guard let self else { return }

            switch result {
            case .success(let message):
                switch message {
                case .string(let text):
                    self.parseResponse(text)
                case .data(let data):
                    if let text = String(data: data, encoding: .utf8) {
                        self.parseResponse(text)
                    }
                @unknown default:
                    break
                }
                // Continue listening
                self.receiveMessages()

            case .failure(let error):
                DispatchQueue.main.async {
                    self.error = error.localizedDescription
                    self.isConnected = false
                }
            }
        }
    }

    private func parseResponse(_ json: String) {
        guard let data = json.data(using: .utf8),
              let response = try? JSONDecoder().decode(DeepgramResponse.self, from: data) else { return }

        guard let channel = response.channel,
              let alternative = channel.alternatives.first else { return }

        DispatchQueue.main.async {
            if response.isFinal {
                self.transcript = alternative.transcript
                self.confidence = alternative.confidence
            }
        }
    }
}

// MARK: - Deepgram Response Models

private struct DeepgramResponse: Codable {
    let channel: DeepgramChannel?
    let isFinal: Bool

    enum CodingKeys: String, CodingKey {
        case channel
        case isFinal = "is_final"
    }
}

private struct DeepgramChannel: Codable {
    let alternatives: [DeepgramAlternative]
}

private struct DeepgramAlternative: Codable {
    let transcript: String
    let confidence: Double
}
