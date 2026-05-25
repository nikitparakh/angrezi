# अंग्रेज़ी (Angrezi)

An iOS app I built to help my mom learn English.

## Why I built this

My mom speaks Hindi as her first language and wanted to get more comfortable
reading, listening to, and speaking English. The popular language-learning apps
weren't a great fit for her:

- They're English-first, with tiny English labels everywhere. The teaching
  language *should* be Hindi until she's ready for more.
- They punish you with timers, lost hearts, and broken streaks. That kind of
  anxiety isn't useful when an adult is squeezing 10 quiet minutes into a busy
  day.
- The text is small. The buttons are small. The voice prompts are fast.

So I built one tailored for her — and for anyone in her shoes.

## What it does

Angrezi teaches English to Hindi speakers from scratch through short,
forgiving daily lessons. It mixes 14 different activity types so practice
doesn't get stale, and tracks long-term retention through spaced repetition
instead of streaks-as-stress.

### Activity types
- **MCQ** — multiple choice on vocabulary and grammar
- **Translate (E→H, H→E)** — sentence translation both ways
- **Listen & Choose** — hear the word, pick the meaning
- **Listen & Repeat** — speak it back; speech-to-text checks accuracy
- **Voice Compare** — pronunciation drill
- **Fill in the Blank** — context grammar
- **Sentence Order** — drag words into the right order
- **Match Pairs** — match Hindi ↔ English
- **Picture Match** — image → word
- **Word Builder** — assemble a word from letters
- **Spelling** — type the English word
- **True / False** — fast comprehension checks
- **Dialogue** — short conversational scenes

### Beyond drills
- **AI Conversation** — a Gemini-backed tutor that chats with her in mixed
  Hindi-English at her level, gently corrects grammar, and explains *why*.
- **Contextual hints** — when she's stuck, the app suggests a small nudge in
  Hindi instead of just showing the answer.
- **Vocabulary browser** — every word she's seen, searchable, with audio.
- **Spaced repetition (SM-2)** — words she struggles with come back sooner;
  words she nails come back later. No homework piles up if she takes a week
  off.
- **No timers, no hearts** — XP exists, but missing a day costs nothing.

## Design decisions driven by who it's for

Every choice in the app comes from watching my mom use phones:

- **Hindi-first UI** — every label, button, and instruction is bilingual,
  with Devanagari first and English second. The app speaks her language.
- **17pt body text, 48pt+ touch targets** — readable without reading glasses,
  tappable without missing.
- **SF Rounded typography** — warmer and friendlier than the default,
  which matters when you're learning something hard.
- **Saffron + cream palette** — warm, not clinical. Inspired by things she
  already finds beautiful.
- **No streak shaming** — the streak counter celebrates good days and stays
  quiet on bad ones.
- **Slow audio mode** — every audio clip can be played at 0.75× or 0.5× speed
  with one tap. Native English at full speed is fast.

## Tech stack

- **Swift 6 / SwiftUI** with the new `@Observable` macro
- **SwiftData** for offline progress, vocabulary, and SRS state
- **MVVM** with typed `Route` navigation via `NavigationStack`
- **Gemini API** for the conversation tutor and grammar correction
- **Deepgram** for speech-to-text (pronunciation checks)
- **AVSpeechSynthesizer** for text-to-speech
- **XcodeGen** to keep `project.yml` as the source of truth
- iOS 17+, iPhone-only, portrait

The app is fully offline-capable for the structured lessons — audio is
pre-generated and bundled, and the SRS engine runs on-device. Only the AI
conversation and live pronunciation features require an internet connection.

## Project layout

```
Angrezi/
├── App/           App entry point
├── Config/        AppConfig (feature flags, constants, secrets loader)
├── Models/
│   ├── SwiftData/ Persisted models (UserProfile, Progress, ReviewItem)
│   └── Content/   Codable structs for the bundled JSON curriculum
├── Views/
│   ├── Activities/  The 14 activity views
│   ├── Lesson/      Lesson player
│   ├── Review/      SRS review session
│   ├── Conversation/ AI tutor chat
│   ├── Vocabulary/  Word browser
│   └── ...
├── ViewModels/    @Observable view models
├── Services/
│   ├── Content/   Loads + caches bundled curriculum JSON
│   ├── Progress/  XP, streaks, lesson completion
│   ├── SRS/       SM-2 spaced-repetition engine
│   ├── Audio/     TTS, STT, playback
│   └── AI/        Gemini integration
├── Engine/        ActivityEngine, LessonSequencer, scoring
├── Navigation/    Typed Route enum, AppRouter
└── Resources/
    ├── Content/   Bundled JSON (courses, vocabulary, grammar rules)
    └── Audio/     Pre-generated audio files
```

## Getting it running

### Prerequisites
- macOS with Xcode 16+
- iOS 17+ simulator or device
- [XcodeGen](https://github.com/yonaskolb/XcodeGen) (optional, only if you
  modify `project.yml`)

### 1. Clone

```bash
git clone https://github.com/nikitparakh/angrezi.git
cd angrezi
```

### 2. Configure API keys

The AI conversation and speech-to-text features need API keys. **The app
still runs without them** — those specific features just degrade gracefully.

You have two options:

**Option A — Xcode scheme environment variables (recommended for development)**

1. Open `Angrezi.xcodeproj` in Xcode.
2. Product → Scheme → Edit Scheme… → Run → Arguments → Environment Variables.
3. Add `GEMINI_API_KEY` ([get one here](https://aistudio.google.com/app/apikey)).
4. Add `DEEPGRAM_API_KEY` ([get one here](https://console.deepgram.com/)).

**Option B — bundled Secrets.plist**

1. Copy the template:
   ```bash
   cp Angrezi/Config/Secrets.example.plist Angrezi/Config/Secrets.plist
   ```
2. Edit `Secrets.plist` and fill in your keys.
3. Add `Secrets.plist` to the `Angrezi` target in Xcode (drag it into the
   project navigator, check the box for the Angrezi target).
4. `Secrets.plist` is gitignored — it stays on your machine.

### 3. Build and run

Open `Angrezi.xcodeproj` in Xcode and hit Run (⌘R). The app launches into
an onboarding flow, then drops into the home tab where she can start a lesson.

## What's not in this repo

- **API keys.** They're loaded at runtime from the environment or a gitignored
  plist — see above.
- **Production audio assets** for some lessons. The bundled audio covers
  the A1 course; later courses generate TTS on first play.
- **A backend.** There isn't one. The app talks directly to Gemini and
  Deepgram. For a production multi-user app you'd want a proxy to keep keys
  off-device.

## License

Personal project. Code is MIT for the curious; the curriculum content
(Hindi translations, lesson copy, grammar explanations) is © 2026 and not
open-licensed.

---

Built with love for ma.
