# Angrezi — Technical Architecture

## Stack
- **UI**: SwiftUI (iOS 17+)
- **State**: @Observable pattern (Swift Observation framework)
- **Persistence**: SwiftData
- **Navigation**: NavigationStack with typed Route enum
- **Networking**: async/await with URLSession
- **Audio**: AVFoundation (playback/recording), Deepgram (STT), AVSpeechSynthesizer (TTS fallback)
- **AI**: Firebase AI Logic (Gemini 2.5 Flash)

## Architecture Pattern: MVVM
- **Models**: SwiftData @Model classes for persistence, Codable structs for JSON content
- **Views**: SwiftUI views, extracted at ~100 lines
- **ViewModels**: @Observable classes injected via @Environment

## Key Design Decisions
1. **Bundled JSON content** — Offline-first. Course content ships with the app as JSON files. No server dependency for core learning.
2. **SwiftData over Core Data** — Simpler API, Swift-native, good enough for our persistence needs.
3. **SM-2 for SRS** — Well-proven spaced repetition algorithm. Pure function implementation for testability.
4. **Activity type registry** — @ViewBuilder mapping from activity type string to SwiftUI view. Extensible for new activity types.
5. **Audio service facade** — Single AudioService manages AVAudioSession transitions between playback and recording.

## Data Flow
```
JSON Bundle → ContentLoader → ContentService (in-memory cache) → Views
User Actions → ViewModels → ProgressService → SwiftData
SwiftData → ReviewScheduler (SM-2 queries) → Review Views
```

## Dependency Injection
Services are injected via SwiftUI @Environment:
- ContentService
- ProgressService
- AudioService (Phase 3)
- GeminiService (Phase 4)
