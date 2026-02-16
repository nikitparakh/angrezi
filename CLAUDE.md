# Project: Angrezi (अंग्रेज़ी)

## Quick Reference
- **Platform**: iOS 17+
- **Language**: Swift 6.0
- **UI Framework**: SwiftUI
- **Architecture**: MVVM with @Observable
- **Data Persistence**: SwiftData
- **Package Manager**: Swift Package Manager
- **Bundle ID**: com.angrezi.app

## XcodeBuildMCP Integration
- Build: `mcp__xcodebuildmcp__build_sim_name_proj`
- Test: `mcp__xcodebuildmcp__test_sim_name_proj`
- Clean: `mcp__xcodebuildmcp__clean`

## Project Structure
Angrezi/
├── App/                    # Entry point, app lifecycle
├── Config/                 # Theme, AppConfig
├── Models/
│   ├── SwiftData/          # Persisted models (UserProfile, Progress, etc.)
│   └── Content/            # Codable structs for JSON content
├── Views/
│   ├── App/                # RootView, SplashView
│   ├── Home/               # Home tab views
│   ├── Course/             # Course/Module/Lesson navigation
│   ├── Lesson/             # Lesson player
│   ├── Activities/         # 14 activity type views
│   ├── Review/             # SRS review views
│   ├── Components/         # Reusable UI components
│   ├── Onboarding/         # First-run flow
│   ├── Vocabulary/         # Vocabulary browser
│   ├── Conversation/       # AI chat
│   └── Settings/           # Preferences
├── ViewModels/             # @Observable view models
├── Services/
│   ├── Content/            # ContentLoader, ContentService, ContentCache
│   ├── Progress/           # ProgressService, StreakService, XPService
│   ├── SRS/                # SM-2 engine, ReviewScheduler
│   ├── Audio/              # AudioPlayer, Recorder, TTS, STT
│   └── AI/                 # GeminiService, ConversationManager
├── Engine/                 # ActivityEngine, LessonSequencer, Scoring
├── Navigation/             # Route, TabRoute, AppRouter
├── Resources/
│   ├── Content/            # Bundled JSON (courses, vocabulary, grammar)
│   └── Audio/              # Pre-generated audio files
└── Tests/

## Coding Standards
- Use @Observable (NOT ObservableObject)
- Use async/await for all async operations
- Use guard for early exits
- Prefer value types (structs) over reference types (classes)
- Extract views when they exceed 100 lines
- Use @Environment for dependency injection
- NavigationStack with typed Route enum
- Hindi-first UI: all user-facing strings bilingual (Hindi + English)
- Minimum 48pt touch targets, 17pt body text
- SF Rounded for typography warmth

## Design System
- Primary: Saffron #FF6B35
- Secondary: Navy #1B2838
- Background: Cream #FFF8F0
- Success: Green #2ECC71
- Warning: Orange #F39C12

## DO NOT
- Use deprecated APIs (NavigationView, ObservableObject)
- Force unwrap (!) without justification
- Create views longer than 150 lines without extracting
- Use timers, hearts, or anxiety-inducing gamification
- Ignore Hindi text rendering in Devanagari

## Key Research
@import RESEARCH.md
@import CURRICULUM_RESEARCH.md
