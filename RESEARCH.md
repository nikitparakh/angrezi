# MomApp - Complete Research Document
## English Learning App for Hindi-Speaking Adults (50+, Non-Tech-Savvy)

---

# TABLE OF CONTENTS

1. [Executive Summary](#1-executive-summary)
2. [Target User Profile](#2-target-user-profile)
3. [Competition Analysis](#3-competition-analysis)
4. [User Testimonials & Insights](#4-user-testimonials--insights)
5. [Activity Types & Pedagogy](#5-activity-types--pedagogy)
6. [Technical Architecture](#6-technical-architecture)
7. [Content Library & Curriculum](#7-content-library--curriculum)
8. [Content Data Format (JSON Schemas)](#8-content-data-format-json-schemas)
9. [Design Principles](#9-design-principles)
10. [Recommended Feature List](#10-recommended-feature-list)

---

# 1. EXECUTIVE SUMMARY

## The Opportunity

**Hello English**, the closest competitor serving Hindi speakers (300M+ users, 22 Indian languages), has been **discontinued**. No existing app adequately serves a 50-year-old, non-tech-savvy, Hindi-speaking woman learning English. This creates a massive market gap.

## Key Research Findings

| Finding | Source |
|---------|--------|
| Roman/Hinglish script preferred over Devanagari (52% vs 1% in digital contexts) | YouTube comment analysis |
| Children's school interactions are the #1 motivation for mothers learning English | User testimonials |
| Fear of judgment is the #1 barrier for older adults, not ability | Academic research + testimonials |
| Speaking practice with patient partners is the #1 most effective learning method | Reddit, Quora, blog testimonials |
| Grammar-first approaches fail; contextual/practical learning works | Comparative app studies |
| 8-12 minute lessons are optimal for mobile adult learners | British Council + mobile learning research |
| Spaced repetition has medium-to-large effect on L2 vocabulary retention | Meta-analysis of 48 experiments (Kim & Webb, 2022) |
| Dual coding (images + words) improves retention by ~25% | Frontiers in Psychology study |
| Hindi speakers' top pronunciation struggles: V/W confusion, TH sounds, word stress | Multiple pronunciation research sources |
| Azure Speech Services provides the best pronunciation assessment API (phoneme-level) | Technical research |
| Deepgram Nova-3 has 27% WER reduction for Hindi, supports Hinglish code-switching | Deepgram docs |

## Recommended Tech Stack

| Component | Primary | Fallback/Offline |
|-----------|---------|-----------------|
| TTS (lesson audio) | Deepgram Aura-2 (pre-generated, cached) | AVSpeechSynthesizer |
| STT (speech input) | Deepgram Nova-3 (`en-IN`) | Apple SpeechAnalyzer (iOS 26+) |
| Pronunciation Assessment | Azure Speech Pronunciation Assessment | Deepgram confidence scores |
| AI Tutor / Chat | Gemini 2.5 Flash via Firebase AI Logic | Pre-cached responses |
| Local Storage | SwiftData | -- |
| Content Delivery | Firebase Remote Config + CDN | Bundled JSON + audio |

## Estimated Cost Per Active User: ~$9.50/month
(Can be significantly reduced with caching and pre-generation)

---

# 2. TARGET USER PROFILE

## Primary Persona: "Sunita Aunty"

| Attribute | Detail |
|-----------|--------|
| Age | 50 years old |
| Language | Native Hindi speaker, limited/no English |
| Tech comfort | Uses WhatsApp and phone calls; not comfortable with complex apps |
| Device | iPhone |
| Learning motivation | Children's school (PTMs, homework), social dignity, doctor visits, banking |
| Available time | 15-20 minutes/day (while cooking, resting, or before bed) |
| Biggest fear | Being judged/laughed at for pronunciation |
| Preferred learning style | Audio-first, listening and speaking over reading and typing |
| Script preference | Roman/Hinglish over Devanagari for reading Hindi on phone |

## Her Real-Life English Needs (Priority Order)

1. **Children's school**: Parent-teacher meetings, homework help, school WhatsApp groups
2. **Doctor visits**: Describing symptoms, understanding prescriptions
3. **Phone calls**: Customer service, booking appointments
4. **Shopping**: Reading labels, asking for help, online shopping
5. **Banking**: Understanding forms, ATM, UPI terms
6. **Social gatherings**: Not feeling left out when others speak English
7. **Digital literacy**: WhatsApp messages, Google searches, app navigation
8. **Travel**: Airport, hotel, asking directions

## What Motivates Her

- Not wanting children to be embarrassed of her (the "English Vinglish" effect)
- Being able to participate in conversations with English-speaking family
- Independence -- not depending on others to translate
- Small visible wins that show progress

## What Makes Her Quit

- Invisible progress
- Fear of being laughed at
- Tech frustration (buggy apps, complicated interfaces)
- Boring, impractical content
- Punitive feedback systems (hearts, penalties)

---

# 3. COMPETITION ANALYSIS

## Competitor Overview

| App | Users | Hindi Support | Pronunciation | For 50+ | Price | Status |
|-----|-------|---------------|---------------|---------|-------|--------|
| Duolingo | 500M+ | Partial (shallow course) | Basic speech recognition | No | Free / $12.99/mo | Active |
| Hello English | 300M+ | Full (22 languages) | Basic | No | Free / $59.99/yr | **Discontinued** |
| ELSA Speak | 50M+ | Interface only | Excellent AI feedback | No | $19.99/mo | Active |
| Cake | 100M+ | Limited | Video-based | No | $13.99/mo | Active |
| Namaste English | Small | Full (Hindi-first) | EnglishDidi AI | Partial | Free | Active |
| English Bolo | Small | Full | Voice recognition | No | Free basic | Active |
| Mondly | 125M+ | Yes (41 languages) | Basic | No | $12.90/mo | Active |
| Babbel | Large | **None** | Basic | Adult-friendly | $8-15/mo | Active |
| Supernova AI | 700K+ | Full (bilingual AI tutor) | AI-based | Partial | ~$5/mo | Active |
| EngVarta | 1M+ | Full | Live human tutors | No | Paid | Active |

## Critical Market Gaps (What NO App Does Well)

1. **No Devanagari/Hindi-first interface** -- All apps treat Hindi as an afterthought
2. **No zero-tech-literacy onboarding** -- No voice-guided navigation, no finger-tap animations
3. **No age-appropriate pacing** -- Every app uses time pressure, penalties, or overwhelming options
4. **No relatable Indian life scenarios** -- No "talk to school teacher" or "understand a prescription"
5. **No deep Hindi-to-English grammar bridging** -- No app explains "Hindi says SOV, English says SVO, here's why"
6. **No warm, patient teacher persona** -- Apps use cartoon characters or cold AI
7. **No voice-first design** -- All apps require significant reading and typing
8. **No family helper integration** -- No way for a child to set up the app for their parent
9. **No WhatsApp-familiar UX** -- The one app every Indian woman 50+ knows is WhatsApp
10. **No offline-first, low-data architecture** -- Video-heavy apps are impractical

## Our Competitive Positioning

| Feature | Competitors | Our App |
|---------|-------------|---------|
| Interface language | English-first | Hindi-first (Roman + Devanagari) |
| Grammar explanations | None or English-only | Hindi explanations comparing Hindi vs English grammar |
| Content scenarios | Western (coffee shops, skiing) | Indian (doctor, school, market, bank, temple) |
| User complexity | Built for 18-35 tech-savvy users | Built for 50+ non-tech-savvy users |
| Learning mode | Read/type heavy | Voice-first (listen and speak) |
| Gamification | Competitive (streaks, hearts, leaderboards) | Gentle (progress celebration, no penalties) |
| Pronunciation | Generic or none | Hindi-specific (V/W, TH, stress patterns) |
| Offline | Limited or none | Offline-first design |
| Family | None | Family helper mode for setup and progress tracking |

---

# 4. USER TESTIMONIALS & INSIGHTS

## What Actually Helps People Learn (From Real Learners)

### Top Methods That Work:
1. **Speaking practice with patient, forgiving partners** -- #1 method across all sources
2. **YouTube channels teaching English through Hindi** (TS Madaan: 12M+ subscribers)
3. **Watching English content with subtitles** (start with cartoons, progress up)
4. **Listening to BBC World Service while doing housework** (passive immersion)
5. **Reading children's books** (simple language, engaging stories)
6. **Google Translate as a quick bridge tool** (reduces real-time anxiety)
7. **One-on-one conversation practice** (less intimidating than groups)

### What Was a Waste of Time:
1. **Duolingo for Hindi-English** (1.5/5 Trustpilot; "repetitious, no explanations, ridiculous sentences")
2. **Grammar-first approaches** ("teachers too busy teaching grammar to give conversation practice")
3. **Apps with broken features** (Hello English was "extremely buggy")
4. **Learning alone without speaking** ("loneliness kills motivation")
5. **English-only instruction for beginners** (ELSA: "no translations, all English")

## Real Personal Stories

- **Geeta Sharma** (mother): "Felt depressed when she had to switch to Hindi at her son's parent-teacher meeting" -- inspired by English Vinglish to learn
- **Puja Singh** (housewife): Embarrassed at social gatherings with husband's English-speaking colleagues
- **DesiDime user's mother**: Hindi medium until class 10, hadn't used English for 30 years -- community recommended TS Madaan YouTube + BBC World Service while doing housework
- **Baya** (informal learner): Failed a job interview, then worked in aged care because elderly people were "more permissive with errors"

## The "English Vinglish" Effect

The 2012 Bollywood film became a cultural touchstone because it depicted real experiences:
- The humiliation of not being able to order food in English
- A daughter being embarrassed of her mother's faltering English
- A husband dismissing his wife because she can't speak English
- "There have been reports that the film has inspired young women in areas where access to English teaching is sparse to improve their language skills"

## Pronunciation: Most Embarrassing Issues (Ranked)

| Rank | Issue | Example | Why Embarrassing |
|------|-------|---------|-----------------|
| 1 | V/W confusion | "version" sounds like "virgin" | Accidental inappropriate words |
| 2 | TH sound | "think" becomes "tink" | Immediately marks as non-native |
| 3 | Retroflex T/D | Sounds "heavy" to English ears | Hard to fix, deeply ingrained |
| 4 | R rolling | "restaurant" sounds distinctly Indian | Social marker |
| 5 | S/Z confusion | "zoo" sounds like "sue" | Meaning changes |
| 6 | Vowel merging | "sheep" = "ship" | Embarrassing misunderstandings |
| 7 | Word stress | "ENgineer" vs "engiNEER" | Sounds uneducated |
| 8 | Cluster breaking | "school" becomes "i-school" | Marker of Hindi medium education |

## Grammar: Most Common Errors

| Error | Hindi Cause | Example |
|-------|-------------|---------|
| Missing articles | Hindi has no a/an/the | "I am doctor" instead of "I am a doctor" |
| Wrong word order | Hindi is SOV, English is SVO | "I market going am" |
| "Myself" introduction | Direct Hindi translation | "Myself Rahul" instead of "I am Rahul" |
| Preposition errors | Hindi uses postpositions | "waiting since 2 hours" instead of "for 2 hours" |
| Tense confusion | Different tense system | "I didn't went" instead of "I didn't go" |
| Question formation | No inversion in Hindi | "Where you are going?" instead of "Where are you going?" |

## Script Preference: Roman/Hinglish Wins

- YouTube comment analysis: **52% Romanized Hindi, 46% English, only 1% Devanagari**
- "Due to low awareness of Devanagari keyboard layouts, many Indian users type Hindi in Roman script"
- **Recommendation**: Default to Roman script for Hindi; offer Devanagari as an option

---

# 5. ACTIVITY TYPES & PEDAGOGY

## Evidence-Based Approach

### Core Learning Principles (Research-Backed):
1. **Spaced Repetition**: Medium-to-large effect on L2 learning (meta-analysis of 48 experiments)
2. **Active Recall**: Production (typing/speaking the answer) > Recognition (choosing from options)
3. **Dual Coding**: Words + images = ~25% better retention than words alone
4. **Contextual Learning**: Words learned in context are recalled better
5. **Shadowing**: 95% of learners reported increased confidence after 3 months
6. **Extensive Reading**: Positive effects across all language domains

### For Older Adults (50+) Specifically:
- **50-100% more repetitions** before moving to new material
- **No countdown timers** that create pressure
- **Explicit instruction** before practice (not discovery learning)
- **Immediate practical value** -- material must have obvious real-world application
- **Font minimum 16pt**, touch targets minimum 44x44 pixels

### For Hindi Speakers Specifically:
- **Sentence reordering exercises are CRITICAL** for SOV-to-SVO transfer
- **Articles (a/an/the) need dedicated, repeated practice** -- #1 grammar error
- **Minimal pair exercises** for V/W, TH, vowel distinctions
- **Both Roman transliteration AND Devanagari** for all Hindi content

## Activity Types (Ranked by Effectiveness)

### Tier 1: Core Activities (Must-Have)

| # | Activity | Why It Works | Skills |
|---|----------|-------------|--------|
| 1 | **Flashcards with SRS** | Active recall + spaced repetition + dual coding | Vocabulary |
| 2 | **Fill in the Blank** | Productive recall in context | Grammar, Vocabulary |
| 3 | **Sentence Reordering** | Directly addresses Hindi SOV → English SVO | Grammar |
| 4 | **Listen and Choose** | Low cognitive load listening comprehension | Listening |
| 5 | **Listen and Repeat** | Pronunciation muscle memory + fluency | Speaking |
| 6 | **Picture-Word Association** | Dual coding, 25% better retention | Vocabulary |
| 7 | **Scenario Dialogues** | Contextual learning, real-world preparation | Speaking, Comprehension |

### Tier 2: Regular Activities (Should-Have)

| # | Activity | Skills |
|---|----------|--------|
| 8 | Multiple Choice (MCQ) | Vocabulary, Grammar review |
| 9 | Match Pairs | Quick vocabulary practice |
| 10 | Dictation (listen and type) | Listening + Writing + Spelling |
| 11 | Short Reading Passages | Reading comprehension |
| 12 | Translation (both directions) | Production + Comprehension |

### Tier 3: Variety Activities (Nice-to-Have)

| # | Activity | Skills |
|---|----------|--------|
| 13 | Story-Based Learning | Engagement, extensive reading |
| 14 | Word Scramble | Spelling reinforcement |
| 15 | Role-Play Scenarios | Advanced speaking practice |
| 16 | Minimal Pairs | Pronunciation fine-tuning |
| 17 | Spot the Error | Grammar awareness |

## Activity Progression Per Lesson

Each lesson should follow this pattern:
1. **Introduction** (1-2 activities): Listen, watch, learn new content
2. **Recognition** (2-3 activities): MCQ, match, true/false -- identify correct answers
3. **Production** (1-2 activities): Fill blank, translate, sentence order -- produce answers
4. **Speaking** (1 activity): Listen-repeat, voice compare -- practice pronunciation

---

# 6. TECHNICAL ARCHITECTURE

## Deepgram

### Text-to-Speech (Aura-2)
- 40+ English voices (American, British, Australian accents)
- **No Hindi-accented English voice** -- but standard accents are appropriate as learning targets
- Sub-200ms latency, high quality
- **Pricing**: $0.030 per 1,000 characters
- **Recommendation**: Pre-generate all lesson audio during content creation. Cache on CDN. This makes TTS nearly free at runtime.

### Speech-to-Text (Nova-3)
- Supports `en-IN` (Indian English) and `hi` (Hindi)
- **27% WER reduction for Hindi** vs previous models
- Handles **Hinglish code-switching** natively
- Word-level timestamps and confidence scores
- **Pricing**: $0.0077/min (monolingual), $0.0092/min (multilingual)
- Free tier: $200 credit, no expiration
- **iOS Integration**: WebSocket API via Starscream library + AVAudioEngine

### Deepgram Limitations
- No native iOS SDK (use WebSocket + REST APIs)
- **No pronunciation assessment feature** -- confidence scores are a rough proxy only
- No Indian English TTS voice

## Gemini AI (via Firebase AI Logic SDK)

### Capabilities for This App
1. **Conversational practice**: Multi-turn chat with bilingual system instructions
2. **Grammar correction**: Correct errors with Hindi explanations
3. **Exercise generation**: Generate personalized exercises based on weak areas
4. **Contextual hints**: Explain vocabulary/grammar in context
5. **Adaptive difficulty**: Adjust based on user performance history
6. **Content generation**: Help generate lesson content at scale

### Integration
- Use **Firebase AI Logic SDK** for iOS (Swift Package Manager)
- Old `generative-ai-swift` SDK is deprecated
- Model: `gemini-2.5-flash` for most features (balance of capability and cost)
- `gemini-2.5-flash-lite` for high-volume simple tasks (grammar checking)

### Pricing
| Model | Input/1M tokens | Output/1M tokens |
|-------|-----------------|------------------|
| Gemini 2.5 Flash | $0.30 | $2.50 |
| Gemini 2.5 Flash-Lite | $0.10 | $0.40 |

Free tier: 10 RPM, 250 RPD for Flash; 15 RPM, 1000 RPD for Flash-Lite.

## Pronunciation Assessment: Azure Speech Services (RECOMMENDED)

This is the **single most important technical decision**. Azure provides what Deepgram cannot:

### Scoring Dimensions
| Score | Description | Granularity |
|-------|-------------|------------|
| AccuracyScore | How closely phonemes match native speaker | Phoneme, Syllable, Word, Full Text |
| FluencyScore | Silent breaks between words | Full Text |
| CompletenessScore | Ratio of pronounced vs reference words | Full Text |
| ProsodyScore | Stress, intonation, speed, rhythm | Full Text (en-US) |
| PronScore | Weighted overall | Full Text |
| ErrorType | Omission, Insertion, Mispronunciation | Word |

### Phoneme-Level Detail
- Returns IPA phoneme alphabet
- `NBestPhonemes` shows N most likely spoken phonemes with confidence
- Example: expected `ɛ`, spoken `ə` with 100% confidence = "you said 'uh' instead of 'eh'"
- **This enables telling the user exactly which sound they mispronounced and how**

### iOS Support
- Native Swift SDK available
- Sample code: `SPXSpeechRecognizer`, `SPXPronunciationAssessmentConfiguration`
- **Pricing**: ~$0.022/minute ($1.32/hour)

## Recommended Architecture

```
┌─────────────────────────────────────────────┐
│                   iOS App                     │
│  ┌─────────┐ ┌──────────┐ ┌──────────────┐  │
│  │ SwiftUI │ │ SwiftData│ │  AVAudio     │  │
│  │   Views │ │ Progress │ │  Engine      │  │
│  └────┬────┘ └────┬─────┘ └──────┬───────┘  │
│       │           │               │           │
│  ┌────┴───────────┴───────────────┴────────┐ │
│  │         Content Manager                  │ │
│  │  (Bundled JSON + Cached Audio + CDN)     │ │
│  └────┬───────────┬───────────────┬────────┘ │
└───────┼───────────┼───────────────┼──────────┘
        │           │               │
   ┌────┴────┐ ┌────┴─────┐  ┌─────┴──────┐
   │Deepgram │ │ Gemini   │  │   Azure    │
   │ STT/TTS │ │ 2.5 Flash│  │  Speech    │
   │ Nova-3  │ │ Firebase │  │  Pronun.   │
   │ Aura-2  │ │ AI Logic │  │ Assessment │
   └─────────┘ └──────────┘  └────────────┘
```

### Offline Strategy
| Feature | Offline? | How |
|---------|----------|-----|
| Lesson content | Yes | Bundled JSON + pre-cached audio |
| TTS playback | Partial | AVSpeechSynthesizer fallback |
| STT recognition | Yes (iOS 26+) | Apple SpeechAnalyzer |
| Pronunciation assessment | No | Requires Azure API |
| AI chat/tutor | No | Requires Gemini API |
| Progress tracking | Yes | SwiftData local storage |
| Streak/notifications | Yes | Local notifications |

### Estimated Per-User Monthly Costs (15 min/day active)
| Service | Monthly Cost |
|---------|-------------|
| Deepgram STT | ~$3.50 |
| Azure Pronunciation | ~$5.00 |
| Deepgram TTS (runtime) | ~$0.50 |
| Gemini 2.5 Flash | ~$0.50 |
| **Total** | **~$9.50** |

Can be reduced significantly by:
- Pre-generating and caching all lesson audio (TTS cost → near zero)
- Using Apple's on-device speech for general input (STT cost reduction)
- Limiting Azure calls to pronunciation-specific exercises only
- Caching Gemini responses for common scenarios

---

# 7. CONTENT LIBRARY & CURRICULUM

## CEFR Framework

| Level | Name | Vocab Size | Guided Hours | For Our User |
|-------|------|-----------|-------------|--------------|
| A1 | Beginner | ~500 words | 0-100 hrs | Months 1-3: Survival English |
| A2 | Elementary | ~1,000 words | 180-200 hrs | Months 3-6: Functional English |
| B1 | Intermediate | ~2,000 words | 350-400 hrs | Months 6-12: Independent English |
| B2 | Upper-Intermediate | ~4,000 words | 500-600 hrs | Months 12-18: Confident English |

At 15 min/day, completing A1 takes ~3-4 months.

## Complete Course Structure (12 Courses, ~360 Lessons)

### A1 Level (4 Courses)

**Course 1: "Pehla Kadam" (First Step) -- English Foundations**
- Module 1.1: The English Alphabet & Sounds (8 lessons)
- Module 1.2: Numbers & Counting (7 lessons)
- Module 1.3: Basic Greetings & Introductions (8 lessons)
- Module 1.4: Colors, Days, Months (7 lessons)
- Module 1.5: Family Members (7 lessons)

**Course 2: "Rozana English" (Everyday English)**
- Module 2.1: Common Objects & Home (7 lessons)
- Module 2.2: Body Parts & Health Basics (7 lessons)
- Module 2.3: Food & Drink (8 lessons)
- Module 2.4: Clothes & Shopping (7 lessons)
- Module 2.5: Actions & Daily Routine (7 lessons)

**Course 3: "Baat-Cheet" (Conversation Basics)**
- Module 3.1: Yes/No & Simple Questions (8 lessons)
- Module 3.2: Directions & Places (7 lessons)
- Module 3.3: Transport & Travel (7 lessons)
- Module 3.4: Weather & Time (6 lessons)

**Course 4: "Pronunciation Basics"**
- Module 4.1: Vowel Sounds (6 lessons)
- Module 4.2: Tricky Consonant Sounds -- TH, V/W, Z/S, F (6 lessons)
- Module 4.3: Word Stress Basics (6 lessons)

### A2 Level (3 Courses)

**Course 5: "Agle Kadam" (Next Steps) -- Building Sentences**
- Module 5.1: Past Tense (8 lessons)
- Module 5.2: Future & Plans (6 lessons)
- Module 5.3: Comparisons & Descriptions (6 lessons)
- Module 5.4: Connecting Ideas (5 lessons)

**Course 6: "Practical English" -- Real-Life Situations**
- Module 6.1: At the Doctor (8 lessons)
- Module 6.2: At the Bank (7 lessons)
- Module 6.3: On the Phone (6 lessons)
- Module 6.4: At School -- Parent-Teacher Meeting (6 lessons)
- Module 6.5: Shopping & Bargaining (7 lessons)

**Course 7: "Pronunciation Improvement"**
- Module 7.1: Consonant Clusters (6 lessons)
- Module 7.2: Sentence Rhythm & Intonation (6 lessons)

### B1 Level (3 Courses)

**Course 8: "Confident English" -- Complex Grammar**
- Module 8.1: Present Perfect & Past Perfect (6 lessons)
- Module 8.2: Conditionals (6 lessons)
- Module 8.3: Passive Voice & Reported Speech (6 lessons)
- Module 8.4: Relative Clauses & Complex Sentences (6 lessons)

**Course 9: "Social English"**
- Module 9.1: Formal vs Informal Speech (6 lessons)
- Module 9.2: Social Situations (weddings, festivals, condolences) (6 lessons)
- Module 9.3: Travel English (6 lessons)

**Course 10: "Advanced Pronunciation"**
- Module 10.1: Connected Speech (6 lessons)

### B2 Level (2 Courses)

**Course 11: "Fluent English"**
- Module 11.1: Advanced Tenses & Modals (6 lessons)
- Module 11.2: Advanced Communication (6 lessons)

**Course 12: "Real World English"**
- Module 12.1: Digital Literacy English (6 lessons)
- Module 12.2: Financial & Legal English (6 lessons)

## Vocabulary Categories (Priority for 50-year-old Indian Woman)

| Category | Word Count | Examples |
|----------|-----------|---------|
| Kitchen & Cooking | ~150 | pot, fry, turmeric, stir |
| Health & Medical | ~120 | fever, headache, tablet, blood pressure |
| Family & Social | ~100 | daughter-in-law, wedding, worried |
| Shopping & Market | ~100 | expensive, discount, kilogram |
| Travel & Transport | ~80 | ticket, platform, directions |
| Banking & Finance | ~80 | account, deposit, ATM, UPI |
| Technology Basics | ~60 | WhatsApp, download, password |
| Religious & Cultural | ~60 | temple, festival, prayer |
| Children's Education | ~60 | homework, exam, marks, teacher |
| Emergency Phrases | ~40 | help, police, hospital, fire |

## Hindi-English Pronunciation Guide

### English Sounds That Don't Exist in Hindi

| Sound | IPA | Example | Hindi Speaker Says | How to Teach |
|-------|-----|---------|-------------------|-------------|
| TH (voiceless) | /θ/ | think | "tink" | Tongue between teeth diagram |
| TH (voiced) | /ð/ | this | "dis" | Tongue between teeth + vibration |
| V (labiodental) | /v/ | very | confused with W | Upper teeth on lower lip |
| W (bilabial) | /w/ | water | confused with V | Rounded lips, no teeth contact |
| /ae/ | /æ/ | cat | "ket" | Jaw drops, tongue forward |
| Z | /z/ | zoo | "sue" | Vibrate vocal cords with S position |
| /ʒ/ | /ʒ/ | vision | "vijan" | Like "sh" but with voice |

### Top Minimal Pairs for Practice
- vine/wine, vest/west, very/wary (V/W)
- think/tank, three/tree, thin/tin (TH voiceless)
- this/dis, them/dem, that/dat (TH voiced)
- ship/sheep, pull/pool, bed/bad (vowels)
- zoo/sue, buzz/bus, rise/rice (Z/S)

## Content Quantity Summary

| Content Type | Total Needed |
|-------------|-------------|
| Courses | 12 |
| Modules | ~52 |
| Lessons | ~360 |
| Activities | ~2,160 |
| Vocabulary words | ~3,500 |
| Grammar rules | ~75 |
| Dialogues | ~70 |
| Audio files | ~7,000 |
| Images | ~1,100 |

---

# 8. CONTENT DATA FORMAT (JSON SCHEMAS)

## Data Hierarchy

```
App
├── Course (12 total)
│   ├── Module (4-5 per course)
│   │   ├── Lesson (5-8 per module)
│   │   │   └── Activity (5-8 per lesson)
│   │   └── Module Quiz
│   └── Course Test
├── Vocabulary Database (standalone)
├── Grammar Rules Database (standalone)
├── Dialogue Library (standalone)
└── Pronunciation Guide (standalone)
```

## Schema 1: Course/Module/Lesson/Activity

```json
{
  "course": {
    "id": "course_a1_01",
    "title_en": "First Step - English Foundations",
    "title_hi": "पहला कदम - अंग्रेजी की नींव",
    "title_hi_roman": "Pehla Kadam - Angrezi ki Neenv",
    "cefr_level": "A1",
    "course_number": 1,
    "description_en": "Learn the English alphabet, numbers, greetings, and basic words",
    "description_hi": "अंग्रेजी वर्णमाला, संख्याएं, अभिवादन और बुनियादी शब्द सीखें",
    "estimated_hours": 15,
    "total_lessons": 30,
    "icon": "assets/icons/course_a1_01.png",
    "color_theme": "#4CAF50",
    "prerequisites": [],
    "modules": [
      {
        "id": "mod_a1_01_01",
        "title_en": "The English Alphabet & Sounds",
        "title_hi": "अंग्रेजी वर्णमाला और ध्वनियाँ",
        "module_number": 1,
        "total_lessons": 8,
        "lessons": [
          {
            "id": "les_a1_01_01_01",
            "title_en": "Vowels A, E, I, O, U",
            "title_hi": "स्वर A, E, I, O, U",
            "lesson_number": 1,
            "lesson_type": "standard",
            "estimated_minutes": 10,
            "xp_reward": 10,
            "objectives": [
              "Recognize the 5 English vowels",
              "Hear and repeat vowel sounds",
              "Match vowels to Hindi equivalents"
            ],
            "new_vocabulary": ["voc_a", "voc_e", "voc_i", "voc_o", "voc_u"],
            "grammar_points": [],
            "activities": [
              {
                "id": "act_001",
                "type": "listen_repeat",
                "order": 1,
                "instruction_en": "Listen and repeat the vowel sound",
                "instruction_hi": "सुनें और स्वर की ध्वनि दोहराएं",
                "content": {
                  "audio_url": "audio/vowels/a_sound.mp3",
                  "display_text": "A",
                  "phonetic": "/eɪ/",
                  "hindi_equivalent": "ए",
                  "example_word": "apple",
                  "example_audio": "audio/words/apple.mp3"
                },
                "time_limit_seconds": null,
                "points": 5,
                "hint": {
                  "text_en": "This sounds like 'ए' in Hindi",
                  "text_hi": "यह हिंदी में 'ए' जैसा लगता है"
                }
              },
              {
                "id": "act_002",
                "type": "match_pairs",
                "order": 2,
                "instruction_hi": "अंग्रेजी अक्षर को उसकी हिंदी ध्वनि से मिलाएं",
                "content": {
                  "pairs": [
                    {"left": "A", "right": "ए", "audio": "audio/vowels/a.mp3"},
                    {"left": "E", "right": "ई", "audio": "audio/vowels/e.mp3"},
                    {"left": "I", "right": "आइ", "audio": "audio/vowels/i.mp3"},
                    {"left": "O", "right": "ओ", "audio": "audio/vowels/o.mp3"},
                    {"left": "U", "right": "यू", "audio": "audio/vowels/u.mp3"}
                  ]
                },
                "points": 10
              },
              {
                "id": "act_003",
                "type": "mcq",
                "order": 3,
                "instruction_hi": "कौन सा अक्षर 'ए' की ध्वनि बनाता है?",
                "content": {
                  "question_audio": "audio/vowels/a_sound.mp3",
                  "options": [
                    {"id": "opt_1", "text": "A", "is_correct": true},
                    {"id": "opt_2", "text": "E", "is_correct": false},
                    {"id": "opt_3", "text": "I", "is_correct": false},
                    {"id": "opt_4", "text": "O", "is_correct": false}
                  ]
                },
                "feedback": {
                  "correct": {
                    "text_hi": "सही! 'A' की ध्वनि 'ए' जैसी है",
                    "audio": "audio/feedback/correct.mp3"
                  },
                  "incorrect": {
                    "text_hi": "सही नहीं। 'A' 'ए' की ध्वनि बनाता है",
                    "audio": "audio/feedback/try_again.mp3"
                  }
                },
                "points": 5
              }
            ]
          }
        ]
      }
    ]
  }
}
```

## Schema 2: Vocabulary Entry

```json
{
  "id": "voc_apple_001",
  "english_word": "apple",
  "hindi_translation": "सेब",
  "hindi_transliteration": "seb",
  "phonetic_ipa": "/ˈæp.əl/",
  "phonetic_simple": "AP-ul",
  "hindi_pronunciation_guide": "ऐपल",
  "part_of_speech": "noun",
  "gender_hi": "masculine",
  "plural": "apples",
  "cefr_level": "A1",
  "difficulty": 1,
  "frequency_rank": 850,
  "categories": ["food", "fruits", "kitchen"],
  "tags": ["countable", "common", "daily-use"],
  "audio": {
    "word_normal": "audio/vocab/apple.mp3",
    "word_slow": "audio/vocab/apple_slow.mp3",
    "sentence": "audio/sentences/i_want_an_apple.mp3"
  },
  "images": {
    "primary": "images/vocab/apple.png",
    "context": "images/context/apple_on_table.png"
  },
  "example_sentences": [
    {
      "en": "I want an apple.",
      "hi": "मुझे एक सेब चाहिए।",
      "transliteration": "mujhe ek seb chahiye",
      "audio": "audio/sentences/i_want_an_apple.mp3",
      "level": "A1"
    },
    {
      "en": "The apple is red.",
      "hi": "सेब लाल है।",
      "transliteration": "seb laal hai",
      "audio": "audio/sentences/the_apple_is_red.mp3",
      "level": "A1"
    }
  ],
  "related_words": ["voc_fruit_001", "voc_red_001"],
  "common_collocations": ["apple juice", "apple pie", "green apple"],
  "cultural_note": {
    "en": "In India, apples are mainly from Kashmir and Himachal Pradesh",
    "hi": "भारत में सेब मुख्यतः कश्मीर और हिमाचल प्रदेश से आते हैं"
  },
  "spaced_repetition": {
    "initial_interval": 1,
    "initial_ease_factor": 2.5
  }
}
```

## Schema 3: Grammar Rule

```json
{
  "id": "gram_articles_001",
  "title_en": "Articles: A, An, The",
  "title_hi": "आर्टिकल्स: A, An, The",
  "cefr_level": "A1",
  "category": "articles",
  "explanation": {
    "en": "English uses 'a', 'an', and 'the' before nouns. Hindi does not have articles.",
    "hi": "अंग्रेजी में संज्ञा से पहले 'a', 'an', और 'the' लगाते हैं। हिंदी में ऐसा नहीं होता।"
  },
  "hindi_comparison": {
    "note_hi": "हिंदी में हम कहते हैं 'मुझे किताब दो' लेकिन अंग्रेजी में कहना पड़ता है 'Give me THE book' या 'Give me A book'",
    "note_en": "In Hindi we say 'mujhe kitaab do' but in English we must say 'Give me THE book' or 'Give me A book'"
  },
  "rules": [
    {
      "rule_hi": "'A' का उपयोग: व्यंजन ध्वनि से शुरू होने वाले शब्दों से पहले",
      "examples": ["a book", "a cat", "a doctor"]
    },
    {
      "rule_hi": "'An' का उपयोग: स्वर ध्वनि से शुरू होने वाले शब्दों से पहले",
      "examples": ["an apple", "an egg", "an umbrella"]
    },
    {
      "rule_hi": "'The' का उपयोग: जब हम किसी विशेष चीज़ की बात करें",
      "examples": ["the sun", "the book on the table"]
    }
  ],
  "common_mistakes": [
    {
      "wrong": "I am doctor.",
      "correct": "I am a doctor.",
      "explanation_hi": "'Doctor' एक countable noun है, इसलिए 'a' लगाना ज़रूरी है"
    },
    {
      "wrong": "Give me water.",
      "correct": "Give me some water. / Give me the water.",
      "explanation_hi": "Uncountable nouns के साथ 'a/an' नहीं लगता, लेकिन 'the' या 'some' लग सकता है"
    }
  ]
}
```

## Schema 4: Dialogue/Conversation

```json
{
  "id": "dial_doctor_visit_001",
  "title_en": "At the Doctor's Office",
  "title_hi": "डॉक्टर के पास",
  "cefr_level": "A2",
  "scenario": "doctor_visit",
  "setting_description": {
    "en": "A woman visits a doctor because she has had a fever for 2 days",
    "hi": "एक महिला डॉक्टर के पास जाती है क्योंकि उसे 2 दिन से बुखार है"
  },
  "characters": [
    {"id": "patient", "name": "Sunita", "role": "Patient", "gender": "female"},
    {"id": "doctor", "name": "Dr. Sharma", "role": "Doctor", "gender": "male"}
  ],
  "turns": [
    {
      "turn_number": 1,
      "character_id": "doctor",
      "text_en": "Good morning. Please sit down. What is the problem?",
      "text_hi": "सुप्रभात। कृपया बैठ जाइए। क्या तकलीफ है?",
      "transliteration": "suprabhat. kripya baith jaiye. kya takleef hai?",
      "audio": "audio/dialogues/doctor_001_t01.mp3",
      "vocabulary_highlights": ["good morning", "sit down", "problem"],
      "grammar_notes": ["Imperative: Please sit down"]
    },
    {
      "turn_number": 2,
      "character_id": "patient",
      "text_en": "Good morning, Doctor. I have had a fever for two days.",
      "text_hi": "सुप्रभात, डॉक्टर। मुझे दो दिन से बुखार है।",
      "transliteration": "suprabhat, doctor. mujhe do din se bukhar hai.",
      "audio": "audio/dialogues/doctor_001_t02.mp3",
      "vocabulary_highlights": ["fever", "two days"],
      "grammar_notes": ["Present perfect: I have had... for two days"]
    }
  ],
  "key_phrases": [
    {"en": "I have had a fever for...", "hi": "मुझे ... से बुखार है"},
    {"en": "My ... hurts", "hi": "मेरे ... में दर्द है"},
    {"en": "How much is the fee?", "hi": "शुल्क कितना है?"}
  ],
  "cultural_context": {
    "hi": "भारत में मरीज़ अक्सर बिना अपॉइंटमेंट के सीधे डॉक्टर के पास जाते हैं। डॉक्टर को 'डॉक्टर साहब' कहना आम बात है।"
  }
}
```

## Schema 5: User Progress

```json
{
  "user_id": "user_001",
  "current_level": "A1",
  "current_course": "course_a1_01",
  "overall_stats": {
    "total_xp": 1250,
    "current_streak": 12,
    "longest_streak": 15,
    "total_lessons_completed": 45,
    "total_time_minutes": 380,
    "total_words_learned": 120,
    "accuracy_rate": 0.78,
    "join_date": "2026-01-15",
    "last_active": "2026-02-16"
  },
  "vocabulary_progress": [
    {
      "vocabulary_id": "voc_apple_001",
      "status": "learned",
      "mastery_level": 4,
      "spaced_repetition": {
        "ease_factor": 2.6,
        "interval_days": 12,
        "repetitions": 5,
        "next_review": "2026-02-26",
        "quality_history": [3, 4, 4, 5, 4]
      }
    }
  ],
  "weak_areas": [
    {"type": "pronunciation", "specific": "th_sound", "accuracy": 0.45},
    {"type": "grammar", "specific": "articles", "accuracy": 0.55}
  ],
  "daily_goals": {
    "target_minutes": 15,
    "target_lessons": 2,
    "today_minutes": 8,
    "today_lessons": 1
  },
  "achievements": [
    {"id": "ach_first_lesson", "title_hi": "पहला कदम!", "earned_date": "2026-01-15"},
    {"id": "ach_7_day_streak", "title_hi": "एक हफ्ते की मेहनत!", "earned_date": "2026-01-22"}
  ]
}
```

## Schema 6: Spaced Repetition (SM-2 Algorithm)

```json
{
  "algorithm": "SM-2",
  "parameters": {
    "initial_ease_factor": 2.5,
    "minimum_ease_factor": 1.3,
    "first_interval_days": 1,
    "second_interval_days": 3,
    "quality_scale": {
      "0": {"label_hi": "बिल्कुल याद नहीं"},
      "1": {"label_hi": "गलत"},
      "2": {"label_hi": "कठिन"},
      "3": {"label_hi": "मुश्किल लेकिन सही"},
      "4": {"label_hi": "अच्छा"},
      "5": {"label_hi": "आसान"}
    },
    "ease_factor_formula": "EF' = EF + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02))",
    "interval_calculation": {
      "if_quality_gte_3": "interval = previous_interval * ease_factor",
      "if_quality_lt_3": "reset repetitions to 0, interval = 1"
    }
  },
  "daily_settings": {
    "max_new_items_per_day": 10,
    "max_review_items_per_day": 50,
    "review_order": "due_first_then_new"
  }
}
```

## Activity Type Definitions

| Type ID | Name | Content Fields |
|---------|------|---------------|
| `mcq` | Multiple Choice | question, options[], correct_answer, feedback |
| `fill_blank` | Fill in Blank | sentence_with_blank, answer, options[] (optional), hint |
| `listen_repeat` | Listen & Repeat | audio_url, display_text, phonetic, hindi_equivalent |
| `match_pairs` | Match Pairs | pairs[{left, right, audio}] |
| `sentence_order` | Sentence Reorder | words[], correct_order[], hindi_translation |
| `picture_match` | Picture Match | items[{word, image, audio}] |
| `translate_eh` | Translate E→H | english_sentence, hindi_answer, audio |
| `translate_he` | Translate H→E | hindi_sentence, english_answer, word_bank[] |
| `listen_choose` | Listen & Choose | audio_url, options[], correct_option |
| `dialogue` | Dialogue Practice | turns[], user_role, prompts[] |
| `spelling` | Spelling | audio_url, correct_spelling, hint_image |
| `word_builder` | Word Builder | scrambled_letters, correct_word, hint |
| `true_false` | True/False | statement, is_true, explanation |
| `voice_compare` | Voice Compare | reference_audio, display_text, phonemes_to_check[] |

---

# 9. DESIGN PRINCIPLES

## For Sunita Aunty (50+, Non-Tech-Savvy)

### UI/UX
1. **Font size minimum 16pt** for body text; allow customization up to 24pt
2. **Touch targets minimum 48x48 pixels** (larger than Apple's 44x44 minimum)
3. **High contrast** (WCAG AAA preferred) -- dark text on light background
4. **Single-level navigation** -- minimize submenus and deep navigation
5. **All icons labeled with text** -- never rely on icons alone
6. **No swiping gestures required** -- tap-only interaction
7. **Clear "back" button always visible** with Hindi label
8. **No countdown timers** that create pressure
9. **Large, clear audio play buttons** throughout
10. **Minimal text on screen** -- prefer audio instructions

### Emotional Design
1. **Patient teacher persona** -- warm, encouraging, never punitive (like a supportive "didi")
2. **Celebrate every small win** -- "Bahut achha!" for correct answers
3. **Gentle error handling** -- "Koi baat nahi, phir se try karein" (No worries, try again)
4. **No hearts/lives system** -- unlimited attempts
5. **No leaderboards** -- personal progress only
6. **Streaks as encouragement, not punishment** -- don't lose streak on missed days, just pause
7. **Progress visible at all times** -- show "You've learned 45 new words!"
8. **Daily motivation tied to real goals** -- "One step closer to your next PTM!"

### Pedagogy
1. **Hindi-first instruction** for all content through A2 level
2. **Roman transliteration alongside Devanagari** -- let user choose preference
3. **Practical scenarios before grammar rules** -- teach "At the doctor" before "Present perfect"
4. **Audio-heavy design** -- every word, sentence, and instruction has audio
5. **50-100% more repetition** than typical apps -- older adults need more cycles
6. **Spaced repetition for vocabulary** using SM-2 algorithm
7. **Explicit Hindi-English comparison** -- "Hindi mein SOV, English mein SVO"
8. **Start with recognition, progress to production** -- MCQ first, then typing
9. **Pronunciation exercises targeting Hindi-specific issues** -- V/W, TH, stress
10. **Real Indian scenarios** -- doctor, school, bank, market, temple

### Accessibility
1. **Works offline** for core lessons (bundled content)
2. **Low data consumption** -- audio + text + simple images, no video
3. **Family helper mode** -- tech-savvy family member can set up and monitor
4. **Voice-first option** -- can navigate and learn primarily through voice
5. **WhatsApp-familiar patterns** -- chat-like interfaces where appropriate
6. **Adjustable speed** for all audio (0.5x, 0.75x, 1.0x)

---

# 10. RECOMMENDED FEATURE LIST

## MVP (Version 1.0) Features

### Core Learning
- [ ] 4 A1 courses with full lesson content (~120 lessons)
- [ ] 14 activity types (MCQ, fill-blank, listen-repeat, match, sentence-order, picture-match, translation, listen-choose, dialogue, spelling, word-builder, true/false, voice-compare, flashcards)
- [ ] 500 vocabulary words with images, audio, Hindi translations, and transliterations
- [ ] 20 A1 grammar rules with Hindi explanations
- [ ] 15 dialogues for real-life scenarios
- [ ] Spaced repetition vocabulary review system (SM-2)

### Voice & Pronunciation
- [ ] Text-to-speech for all English content (Deepgram Aura-2, pre-generated)
- [ ] Speech-to-text for speaking exercises (Deepgram Nova-3)
- [ ] Pronunciation assessment with phoneme-level feedback (Azure Speech)
- [ ] Listen and repeat with visual pronunciation feedback
- [ ] Speed control for all audio (0.5x, 0.75x, 1.0x)
- [ ] Minimal pair exercises for Hindi-specific sounds (V/W, TH)

### AI Features
- [ ] AI conversation practice (Gemini 2.5 Flash) -- practice English dialogues
- [ ] AI grammar correction with Hindi explanations
- [ ] Adaptive hint system -- Gemini generates contextual hints when user is stuck

### Progress & Motivation
- [ ] XP and progress tracking (SwiftData local storage)
- [ ] Gentle streak system (pauses, doesn't reset)
- [ ] Achievement badges with Hindi names
- [ ] Daily goal setting (minutes/lessons)
- [ ] "Words learned" counter prominently displayed
- [ ] Course progress visualization

### UX for Target User
- [ ] Full Hindi interface (Roman + Devanagari option)
- [ ] Voice-guided onboarding tutorial
- [ ] Large text, large buttons, high contrast
- [ ] No timers, no hearts, no penalties
- [ ] Offline mode for all bundled lessons
- [ ] Push notification reminders (local, configurable)

## Version 2.0 Features
- [ ] A2 courses (Courses 5-7, ~90 more lessons)
- [ ] Family helper mode (setup by family, progress sharing)
- [ ] Vocabulary section (browse, search, flashcard review)
- [ ] Daily vocabulary word with notification
- [ ] Reading section with graded short stories
- [ ] Expanded AI conversation scenarios
- [ ] WhatsApp-style chat interface for AI tutor

## Version 3.0 Features
- [ ] B1-B2 courses (Courses 8-12)
- [ ] Live pronunciation coaching sessions
- [ ] Community features (learner forum, study groups)
- [ ] Personalized weak-area remediation
- [ ] Cultural content (festivals, recipes, stories in English)
- [ ] Export progress reports

---

# SOURCES

## Competition Analysis
- [Duolingo English for Hindi Wiki](https://duolingo.fandom.com/wiki/English_for_Hindi)
- [Duolingo Gamification Secrets](https://www.orizon.co/blog/duolingos-gamification-secrets)
- [Hello English Wikipedia](https://en.wikipedia.org/wiki/Hello_English)
- [ELSA Speak Reviews](https://www.fluentu.com/blog/reviews/elsa-speak/)
- [Cake App](https://cake.day/)
- [Namaste English](https://play.google.com/store/apps/details?id=com.hinkhoj.learn.english)
- [EnglishBolo](https://www.englishbolo.com/)
- [Supernova AI](https://www.getsupernova.ai/)
- [EngVarta](https://engvarta.com/)
- [Duolingo Trustpilot](https://www.trustpilot.com/review/duolingo.com)

## Pedagogy & Research
- [Kim & Webb (2022) - Spaced Practice Meta-Analysis](https://onlinelibrary.wiley.com/doi/abs/10.1111/lang.12479)
- [Dual Coding Theory - Frontiers in Psychology](https://www.frontiersin.org/journals/psychology/articles/10.3389/fpsyg.2022.834706/full)
- [Mobile-Assisted Language Learning Meta-Analysis (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC9479751/)
- [Elderly Language Learning (PMC)](https://pmc.ncbi.nlm.nih.gov/articles/PMC7531930/)
- [Age-Friendly App Design (PMC 2025)](https://pmc.ncbi.nlm.nih.gov/articles/PMC12350549/)
- [SOV-to-SVO Processing](https://pmc.ncbi.nlm.nih.gov/articles/PMC10540767/)
- [Extensive Reading Meta-Analysis](https://link.springer.com/article/10.1007/s10648-025-10068-6)

## Pronunciation
- [Hindi-English Pronunciation Challenges](https://hadarshemesh.com/magazine/english-for-urdu-and-hindi-speakers/)
- [BoldVoice: Indian English Pronunciation](https://www.boldvoice.com/blog/english-pronunciation-indian-speakers)
- [ELSA Blog: Hindi Speaker Errors](https://blog.elsaspeak.com/en/10-english-pronounciation-errors-by-hindi-speakers/)
- [Common Mistakes by Hindi Speakers](https://englishintohindi.in/blogs/news/most-common-english-mistakes-made-by-hindi-speakers-and-how-to-fix-them)

## Technical
- [Deepgram TTS Models](https://developers.deepgram.com/docs/tts-models)
- [Deepgram STT Language Support](https://developers.deepgram.com/docs/language)
- [Deepgram iOS Integration](https://deepgram.com/learn/ios-live-transcription)
- [Deepgram Pricing](https://deepgram.com/pricing)
- [Azure Speech Pronunciation Assessment](https://learn.microsoft.com/en-us/azure/ai-services/speech-service/how-to-pronunciation-assessment)
- [Firebase AI Logic SDK](https://firebase.google.com/docs/ai-logic/get-started)
- [Gemini API Pricing](https://ai.google.dev/gemini-api/docs/pricing)
- [Apple SpeechAnalyzer (WWDC25)](https://developer.apple.com/videos/play/wwdc2025/277/)

## User Testimonials
- [Duolingo Trustpilot Reviews](https://www.trustpilot.com/review/duolingo.com) (7,398 reviews, 1.5/5)
- Reddit: r/languagelearning, r/EnglishLearning, r/india
- Quora: Hindi speaker English learning experiences
- DesiDime.com: Thread on mother learning English
- Medium blogs: Personal journeys of Hindi-to-English learners
- News Nation TV: English Vinglish-inspired learning stories

## Curriculum & Content
- [CEFR Level Descriptions](https://www.coe.int/en/web/common-european-framework-reference-languages/level-descriptions)
- [Cambridge Guided Learning Hours](https://support.cambridgeenglish.org/hc/en-gb/articles/202838506)
- [SM-2 Spaced Repetition Algorithm](https://github.com/thyagoluciano/sm2)
- [Duolingo Spaced Repetition Research](https://research.duolingo.com/papers/settles.acl16.pdf)
- [NCERT National Curriculum Framework](https://ncf.ncert.gov.in/)
