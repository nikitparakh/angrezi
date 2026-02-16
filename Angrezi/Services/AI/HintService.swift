import Foundation

/// Provides contextual hints for activities after wrong attempts.
@Observable
final class HintService {
    private let gemini: GeminiService

    init(gemini: GeminiService = GeminiService()) {
        self.gemini = gemini
    }

    /// Generate a hint for the given activity after the user got it wrong.
    func getHint(activity: Activity, wrongAnswer: String) async -> String {
        guard gemini.isConfigured else {
            return localHint(for: activity)
        }

        let prompt = """
        The student is learning English (A1 level, Hindi speaker).
        They are doing a \(activity.type.rawValue) activity.
        Instruction: \(activity.instructionHi ?? activity.instructionEn ?? "")
        They answered: "\(wrongAnswer)" which is wrong.

        Give a SHORT hint in Hindi (1-2 sentences) to help them find the correct answer.
        Don't give the answer directly. Be encouraging.
        Format: Hindi hint\n(Transliteration)
        """

        if let hint = await gemini.generate(prompt: prompt) {
            return hint
        }
        return localHint(for: activity)
    }

    // MARK: - Local Fallback Hints

    private func localHint(for activity: Activity) -> String {
        if let hint = activity.hint {
            return hint.displayHindi
        }

        switch activity.type {
        case .mcq, .listenChoose:
            return "सभी विकल्प ध्यान से पढ़ें\n(Sabhi vikalp dhyan se padhein)"
        case .fillBlank:
            return "वाक्य का अर्थ समझें, फिर खाली जगह भरें\n(Vaaky ka arth samjhein)"
        case .matchPairs:
            return "एक-एक जोड़ी मिलाएं, जल्दी न करें\n(Ek-ek jodi milayen)"
        case .sentenceOrder:
            return "पहले हिंदी अनुवाद पढ़ें, फिर अंग्रेज़ी शब्दों को क्रम में लगाएं\n(Pehle Hindi anuvad padhein)"
        case .translateEH, .translateHE:
            return "शब्द-शब्द अनुवाद करें\n(Shabd-shabd anuvad karein)"
        case .spelling, .wordBuilder:
            return "ध्वनि सुनें और अक्षर सोचें\n(Dhvani sunein aur akshar sochein)"
        case .trueFalse:
            return "वाक्य को ध्यान से पढ़ें\n(Vaaky ko dhyan se padhein)"
        default:
            return "फिर से कोशिश करें, आप कर सकते हैं!\n(Phir se koshish karein)"
        }
    }
}
