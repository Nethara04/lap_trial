# BoundaryBuddy

> **Platform:** Android (Flutter / Dart)  
> **Target Branch:** `lap` (`Nethara04/lap_trial`)  
> **Status:** Prototype — source code & unit tests complete; release APK pending Flutter/Android SDK setup

---

## Overview

**BoundaryBuddy** is an offline-first Flutter app that helps users practice everyday boundary-setting conversations in a calm, supportive, text-based environment. Users can practice **saying no**, **asking for help**, and **responding to repeated pressure**—without signing in or using paid APIs.

> **Disclaimer:** BoundaryBuddy is an educational practice tool, **not therapy**. If a situation ever feels threatening or unsafe, leave if you can and reach out to a trusted person or local support service.

---

## Project Structure

```text
.
├── Source-Code/
│   ├── lib/
│   │   ├── app.dart                        # Bottom navigation (Home, Practice, Phrases, Progress, Settings)
│   │   ├── models/boundary_models.dart     # Scenario, DialogueNode, ResponseChoice, FeedbackInfo, PracticeSession, UserPreferences
│   │   ├── services/
│   │   │   ├── conversation_engine.dart    # Validated, loop-free dialogue engine (separate from UI)
│   │   │   ├── reply_feedback_service.dart # Rule-based wording feedback (no emotion guessing)
│   │   │   └── scenario_repository.dart    # 3 branching starter scenarios
│   │   ├── screens/
│   │   │   ├── home_screen.dart
│   │   │   ├── scenario_list_screen.dart
│   │   │   ├── practice_screen.dart
│   │   │   ├── phrase_library_screen.dart
│   │   │   ├── progress_screen.dart
│   │   │   └── settings_screen.dart
│   │   └── theme/app_theme.dart            # Calm Material 3 light & dark themes
│   └── test/boundary_buddy_test.dart       # Unit tests for dialogue engine & feedback rules
├── apk/                                    # Target location for apk/BoundaryBuddy.apk
├── CHANGELOG.md                            # Two-commit progression log
└── README.md
```

---

## Starter Scenarios

1. **Declining an Extra Shift** (*Saying No*, Beginner) — Clear refusal vs. uncertain reply leading to a follow-up request, with 3 endings.
2. **Asking for Help on a Deadline** (*Asking for Help*, Beginner) — Direct request to a teacher vs. avoiding help with a supportive check-in, with 2 endings.
3. **Responding to Repeated Pressure** (*Responding to Pressure*, Intermediate) — Calm repetition vs. flexible compromise vs. reactive reply, with 3 endings.

---

## Feedback Rules

- Evaluates custom replies using transparent keyword/pattern rules (`ReplyFeedbackService`).
- Checks whether wording is **understandable**, **direct**, **respectful**, and **unnecessarily harsh**.
- Accepts short refusals without apologies (e.g., `"No, I can't tonight."`).
- Never guesses a user's feelings or personality.
- Marks empty, very short, or unmatched replies as **`Feedback (Uncertain)`**.
- Users can **Skip** or **Disagree** with any feedback.

---

## Privacy & Safety

- **Offline-first:** No backend, no accounts, no paid APIs.
- **No background recording:** Optional speech-to-text is off by default; text input is always available.
- **Minimal local data:** Progress and settings stay on the device, with a **Reset progress & delete local data** control in Settings.
- **No streak penalties or guilt-based reminders.**

---

## Setup & Release APK Build Steps

1. Install **Flutter SDK**, **JDK 17+**, and **Android SDK**.
2. Verify with:
   ```bash
   flutter doctor
   ```
3. Build and test from `Source-Code/`:
   ```bash
   cd Source-Code
   flutter pub get
   flutter analyze
   flutter test
   flutter build apk --release
   ```
4. Copy the APK to `apk/BoundaryBuddy.apk`:
   ```bash
   copy build\app\outputs\flutter-apk\app-release.apk ..\apk\BoundaryBuddy.apk
   ```

---

## Actual Test Results & Known Limitations

- **Git:** Verified (`git version 2.56.1.windows.2`), branch `lap` tracking `origin/lap`.
- **Release APK (`apk/BoundaryBuddy.apk`):** **Not built in this environment** because Flutter SDK, JDK 17+, and Android SDK are not installed / not in `PATH`.
- **`flutter analyze` / `flutter test` / real Android phone testing:** **Not executed** in this environment for the same reason.
- **Unit tests written:** [boundary_buddy_test.dart](Source-Code/test/boundary_buddy_test.dart) covers scenario validation (no loops/missing nodes), branching endings, replay `reset()`, invalid target detection, and `ReplyFeedbackService` rules.
- **No clinical claims:** BoundaryBuddy is for educational practice only.

---

## Changelog

Every milestone follows the two-commit progression workflow tracked in [CHANGELOG.md](CHANGELOG.md).
