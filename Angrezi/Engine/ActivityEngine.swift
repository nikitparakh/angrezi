import Foundation

// MARK: - ActivityEngine

enum ActivityEngine {

    // MARK: - Public

    static func score(activity: Activity, userAnswer: String) -> ActivityScore {
        let maxPoints = activity.points
        switch activity.type {
        case .mcq, .listenChoose:
            return scoreMCQ(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .fillBlank:
            return scoreFillBlank(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .trueFalse:
            return scoreTrueFalse(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .translateEH:
            return scoreTranslateEH(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .translateHE:
            return scoreTranslateHE(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .spelling, .wordBuilder:
            return scoreSpelling(content: activity.content, userAnswer: userAnswer, maxPoints: maxPoints)
        case .listenRepeat, .matchPairs, .sentenceOrder, .pictureMatch, .dialogue, .voiceCompare:
            // Interactive types — scoring handled by the view itself
            return ActivityScore(
                isCorrect: true,
                pointsEarned: maxPoints,
                maxPoints: maxPoints,
                feedback: "बहुत अच्छा!"
            )
        }
    }

    // MARK: - Private Scorers

    private static func scoreMCQ(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        guard let correctId = content.correctOptionId else {
            return incorrectResult(maxPoints: maxPoints)
        }
        let isCorrect = correctId == userAnswer
        return ActivityScore(
            isCorrect: isCorrect,
            pointsEarned: isCorrect ? maxPoints : 0,
            maxPoints: maxPoints,
            feedback: isCorrect ? correctFeedback : incorrectFeedback
        )
    }

    private static func scoreFillBlank(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmed = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        // Check against correctAnswer and acceptableAnswers
        if let answer = content.correctAnswerString {
            if trimmed == answer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() {
                return correctResult(maxPoints: maxPoints)
            }
        }
        if let acceptable = content.acceptableAnswers {
            for ans in acceptable where trimmed == ans.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() {
                return correctResult(maxPoints: maxPoints)
            }
        }
        return incorrectResult(maxPoints: maxPoints)
    }

    private static func scoreTrueFalse(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        guard let expected = content.correctAnswerBool else {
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

    private static func scoreTranslateEH(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmed = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if let acceptable = content.acceptableAnswersHi {
            for ans in acceptable where trimmed == ans.lowercased() {
                return correctResult(maxPoints: maxPoints)
            }
        }
        return incorrectResult(maxPoints: maxPoints)
    }

    private static func scoreTranslateHE(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmed = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        if let acceptable = content.acceptableAnswersEn {
            for ans in acceptable where trimmed == ans.lowercased() {
                return correctResult(maxPoints: maxPoints)
            }
        }
        return incorrectResult(maxPoints: maxPoints)
    }

    private static func scoreSpelling(content: ActivityContent, userAnswer: String, maxPoints: Int) -> ActivityScore {
        let trimmed = userAnswer.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()

        var expected: String?
        if let correctSpelling = content.correctSpelling {
            expected = correctSpelling
        } else if let correctWord = content.correctWord {
            expected = correctWord
        }

        guard let expectedWord = expected else {
            return incorrectResult(maxPoints: maxPoints)
        }

        let isCorrect = trimmed == expectedWord.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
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

    private static func correctResult(maxPoints: Int) -> ActivityScore {
        ActivityScore(isCorrect: true, pointsEarned: maxPoints, maxPoints: maxPoints, feedback: correctFeedback)
    }

    private static func incorrectResult(maxPoints: Int) -> ActivityScore {
        ActivityScore(isCorrect: false, pointsEarned: 0, maxPoints: maxPoints, feedback: incorrectFeedback)
    }
}
