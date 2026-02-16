import Foundation

/// Corrects English grammar and explains errors in Hindi.
@Observable
final class GrammarCorrectionService {
    private let gemini: GeminiService
    private(set) var isLoading = false

    init(gemini: GeminiService = GeminiService()) {
        self.gemini = gemini
    }

    /// Correct an English sentence and explain errors in Hindi.
    func correct(_ text: String) async -> GrammarCorrection? {
        guard gemini.isConfigured else { return nil }

        isLoading = true
        defer { isLoading = false }

        let prompt = """
        The student wrote this English sentence: "\(text)"

        If there are grammar errors:
        1. Show the corrected sentence
        2. Explain each error in Hindi (simple, A1 level)
        3. Give a transliteration of the Hindi explanation

        If the sentence is correct, say so encouragingly in Hindi.

        Format your response exactly like:
        CORRECTED: [corrected sentence or "CORRECT" if no errors]
        EXPLANATION: [Hindi explanation]
        TRANSLITERATION: [Roman Hindi]
        """

        guard let response = await gemini.generate(prompt: prompt) else { return nil }
        return parseCorrection(response, original: text)
    }

    private func parseCorrection(_ response: String, original: String) -> GrammarCorrection {
        let lines = response.components(separatedBy: "\n")
        var corrected = original
        var explanation = ""
        var transliteration = ""

        for line in lines {
            let trimmed = line.trimmingCharacters(in: .whitespaces)
            if trimmed.hasPrefix("CORRECTED:") {
                let value = trimmed.replacingOccurrences(of: "CORRECTED:", with: "").trimmingCharacters(in: .whitespaces)
                if value.uppercased() != "CORRECT" {
                    corrected = value
                }
            } else if trimmed.hasPrefix("EXPLANATION:") {
                explanation = trimmed.replacingOccurrences(of: "EXPLANATION:", with: "").trimmingCharacters(in: .whitespaces)
            } else if trimmed.hasPrefix("TRANSLITERATION:") {
                transliteration = trimmed.replacingOccurrences(of: "TRANSLITERATION:", with: "").trimmingCharacters(in: .whitespaces)
            }
        }

        return GrammarCorrection(
            original: original,
            corrected: corrected,
            isCorrect: corrected == original,
            explanationHi: explanation,
            transliteration: transliteration
        )
    }
}

struct GrammarCorrection {
    let original: String
    let corrected: String
    let isCorrect: Bool
    let explanationHi: String
    let transliteration: String
}
