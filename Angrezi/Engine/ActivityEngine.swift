import Foundation

// MARK: - ActivityEngine

enum ActivityEngine {

    // MARK: - Public

    static func score(activity: Activity, userAnswer: String) -> ActivityScore {
        let maxPoints = activity.points
        switch activity.type {
        case .mcq:
            return scoreMCQ(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .fillBlank:
            return scoreFillBlank(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .trueFalse:
            return scoreTrueFalse(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .translateEH, .translateHE:
            return scoreTranslate(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .spelling, .wordBuilder:
            return scoreSpelling(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        default:
            // For interactive types (match_pairs, sentence_order, listen_repeat, etc.),
            // scoring is handled by the view itself.
            return ActivityScore(
                isCorrect: true,
                pointsEarned: maxPoints,
                maxPoints: maxPoints,
                feedback: "बहुत अच्छा!"
            )
        }
    }

    // MARK: - Private Scorers

    /// MCQ: check if userAnswer matches the id of the correct option.
    private static func scoreMCQ(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        guard let options = content.options else {
            return incorrectResult(maxPoints: maxPoints)
        }
        let correctOption = options.first { $0.isCorrect }
        let isCorrect = correctOption?.id == userAnswer
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    /// FillBlank: check if userAnswer matches content.answer (case-insensitive, trimmed).
    private static func scoreFillBlank(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        guard let answer = content.answer else {
            return incorrectResult(maxPoints: maxPoints)
        }
        let isCorrect = userAnswer
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .caseInsensitiveCompare(answer.trimmingCharacters(in: .whitespacesAndNewlines)) == .orderedSame
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    /// TrueFalse: check if userAnswer ("true"/"false") matches content.isTrue.
    private static func scoreTrueFalse(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        guard let expected = content.isTrue else {
            return incorrectResult(maxPoints: maxPoints)
        }
        let userBool = userAnswer.lowercased() == "true"
        let isCorrect = userBool == expected
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    /// Translate: check userAnswer against acceptable answers (english or hindi depending on direction).
    private static func scoreTranslate(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmedAnswer = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // Collect all acceptable answers
        var acceptableAnswers: [String] = []
        if let englishAnswer = content.englishAnswer {
            acceptableAnswers.append(englishAnswer.lowercased())
        }
        if let hindiAnswer = content.hindiAnswer {
            acceptableAnswers.append(hindiAnswer.lowercased())
        }
        if let answer = content.answer {
            acceptableAnswers.append(answer.lowercased())
        }

        let isCorrect = acceptableAnswers.contains { acceptable in
            trimmedAnswer == acceptable.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    /// Spelling / WordBuilder: exact match on correct word or spelling (case-insensitive, trimmed).
    private static func scoreSpelling(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmedAnswer = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // Check against correctSpelling or correctWord
        var expected: String?
        if let correctSpelling = content.correctSpelling {
            expected = correctSpelling
        } else if let correctWord = content.correctWord {
            expected = correctWord
        }

        guard let expectedWord = expected else {
            return incorrectResult(maxPoints: maxPoints)
        }

        let isCorrect = trimmedAnswer == expectedWord.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    // MARK: - Feedback Constants

    private static let correctFeedback = "सही! बहुत अच्छा!"
    private static let incorrectFeedback = "कोई बात नहीं, फिर से कोशिश करें"

    // MARK: - Helpers

    private static func incorrectResult(maxPoints: Int) -> ActivityScore {
        ActivityScore(
            isCorrect: false,
            pointsEarned: 0,
            maxPoints: maxPoints,
            feedback: incorrectFeedback
        )
    }
}
