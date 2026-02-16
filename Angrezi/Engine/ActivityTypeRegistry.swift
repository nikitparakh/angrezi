import SwiftUI

enum ActivityTypeRegistry {

    @ViewBuilder
    static func view(for activity: Activity, onComplete: @escaping (ActivityScore) -> Void) -> some View {
        switch activity.type {
        case .mcq:
            MCQActivityView(activity: activity, onComplete: onComplete)
        case .fillBlank:
            FillBlankActivityView(activity: activity, onComplete: onComplete)
        case .listenRepeat:
            ListenRepeatActivityView(activity: activity, onComplete: onComplete)
        case .matchPairs:
            MatchPairsActivityView(activity: activity, onComplete: onComplete)
        case .sentenceOrder:
            SentenceOrderActivityView(activity: activity, onComplete: onComplete)
        case .pictureMatch:
            PictureMatchActivityView(activity: activity, onComplete: onComplete)
        case .translateEH:
            TranslateEHActivityView(activity: activity, onComplete: onComplete)
        case .translateHE:
            TranslateHEActivityView(activity: activity, onComplete: onComplete)
        case .listenChoose:
            ListenChooseActivityView(activity: activity, onComplete: onComplete)
        case .dialogue:
            DialogueActivityView(activity: activity, onComplete: onComplete)
        case .spelling:
            SpellingActivityView(activity: activity, onComplete: onComplete)
        case .wordBuilder:
            WordBuilderActivityView(activity: activity, onComplete: onComplete)
        case .trueFalse:
            TrueFalseActivityView(activity: activity, onComplete: onComplete)
        case .voiceCompare:
            VoiceCompareActivityView(activity: activity, onComplete: onComplete)
        }
    }
}
