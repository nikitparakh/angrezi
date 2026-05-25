import Foundation

/// Service for interacting with the Gemini API for conversational AI.
/// Uses the REST API directly (can be swapped for Firebase AI Logic SDK later).
@Observable
final class GeminiService {
    private let apiKey: String
    private let model = "gemini-2.5-flash"
    private let baseURL = "https://generativelanguage.googleapis.com/v1beta"

    private(set) var isLoading = false
    private(set) var error: String?

    init(apiKey: String = AppConfig.geminiAPIKey) {
        self.apiKey = apiKey
    }

    var isConfigured: Bool { !apiKey.isEmpty }

    // MARK: - Generate Content

    /// Send a single prompt and get a response.
    func generate(prompt: String, systemInstruction: String? = nil) async -> String? {
        guard isConfigured else {
            error = "Gemini API key not configured"
            return nil
        }

        isLoading = true
        error = nil
        defer { isLoading = false }

        guard let url = URL(string: "\(baseURL)/models/\(model):generateContent?key=\(apiKey)") else {
            error = "Invalid API URL"
            return nil
        }

        let contents: [[String: Any]] = [
            ["role": "user", "parts": [["text": prompt]]]
        ]

        var body: [String: Any] = ["contents": contents]

        if let systemInstruction {
            body["systemInstruction"] = ["parts": [["text": systemInstruction]]]
        }

        body["generationConfig"] = [
            "temperature": 0.7,
            "maxOutputTokens": 1024
        ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            return parseResponse(data)
        } catch {
            self.error = error.localizedDescription
            return nil
        }
    }

    // MARK: - Multi-turn Chat

    /// Send a conversation with history and get a response.
    func chat(messages: [(role: String, text: String)], systemInstruction: String? = nil) async -> String? {
        guard isConfigured else {
            error = "Gemini API key not configured"
            return nil
        }

        isLoading = true
        error = nil
        defer { isLoading = false }

        guard let url = URL(string: "\(baseURL)/models/\(model):generateContent?key=\(apiKey)") else {
            error = "Invalid API URL"
            return nil
        }

        let contents = messages.map { msg in
            ["role": msg.role, "parts": [["text": msg.text]]] as [String: Any]
        }

        var body: [String: Any] = ["contents": contents]

        if let systemInstruction {
            body["systemInstruction"] = ["parts": [["text": systemInstruction]]]
        }

        body["generationConfig"] = [
            "temperature": 0.7,
            "maxOutputTokens": 1024
        ]

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        do {
            let (data, _) = try await URLSession.shared.data(for: request)
            return parseResponse(data)
        } catch {
            self.error = error.localizedDescription
            return nil
        }
    }

    // MARK: - Parse

    private func parseResponse(_ data: Data) -> String? {
        guard let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let candidates = json["candidates"] as? [[String: Any]],
              let first = candidates.first,
              let content = first["content"] as? [String: Any],
              let parts = content["parts"] as? [[String: Any]],
              let text = parts.first?["text"] as? String else {
            error = "Failed to parse Gemini response"
            return nil
        }
        return text
    }
}
