# Changelog

---

## [9dac1af] - 2027-01-02 20:53:34 IST

- **Progression**: `48ea888` --> `3864c28` --> `9dac1af`
- **Old Commit Hash**: `48ea888`
- **New Commit Hash**: `9dac1af`
- **Timestamp (IST)**: `2027-01-02 20:53:34 IST`
- **Commit Message**: `Prepare and submit the project`

### Progression Summary
Updated `README.md` with BoundaryBuddy setup steps, starter scenarios, feedback rules, privacy/safety details, actual test results, and known limitations.
Verified Git identity (`nethara04`), repository (`Nethara04/lap_trial`), and target branch (`lap`).
Noted that `apk/BoundaryBuddy.apk` could not be built in this environment because Flutter SDK, JDK 17+, and Android SDK are not installed.

### Keylogger Report
The latest log file (`2027-01-02__20-35-08.log`) shows copying prompt 20 from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting it into VS Code (`greatest`), running `git add .`, invoking `commit-progression-changelog-builder`, and pasting the commit message.
The recorded actions match the staged `README.md` submission update.

---

## [48ea888] - 2027-01-02 20:49:53 IST

- **Progression**: `e7f1d9e` --> `5ab3989` --> `48ea888`
- **Old Commit Hash**: `e7f1d9e`
- **New Commit Hash**: `48ea888`
- **Timestamp (IST)**: `2027-01-02 20:49:53 IST`
- **Commit Message**: `. Handle errors and keep the app smooth and Test the complete app`

### Progression Summary
Added `Source-Code/test/boundary_buddy_test.dart` covering scenario loop-free validation, branching endings, replay reset, invalid node detection, and reply feedback rules.
Documented offline error handling and noted that Flutter SDK, JDK, and Android SDK are not installed in this environment.
Updated `setup/keylogger/Windows/logs/2027-01-02__20-35-08.log` with the latest session activity.

### Keylogger Report
The latest log file (`2027-01-02__20-35-08.log`) shows copying prompts 18 and 19 from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting them into VS Code (`greatest`), running `git add .`, invoking `commit-progression-changelog-builder`, and assembling the commit message.
The recorded actions match the staged unit test additions.

---

## [e7f1d9e] - 2027-01-02 20:47:37 IST

- **Progression**: `f9fe2ba` --> `14625c9` --> `e7f1d9e`
- **Old Commit Hash**: `f9fe2ba`
- **New Commit Hash**: `e7f1d9e`
- **Timestamp (IST)**: `2027-01-02 20:47:37 IST`
- **Commit Message**: `Add reflection and a phrase library and Track practice and let users create scenarios and Add settings, privacy and support`

### Progression Summary
Added `phrase_library_screen.dart` with searchable, bookmarkable, and editable phrases plus a safety reminder about leaving unsafe situations.
Added `progress_screen.dart` with weekly summaries, commonly practised skills, and a local template preview for creating custom practice sessions.
Added `settings_screen.dart` with theme, text size, speech toggle, gentle reminders, local data deletion, and support disclaimer, wired into `app.dart`.

### Keylogger Report
The latest log file (`2027-01-02__20-35-08.log`) shows copying prompts 15–17 from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting them into VS Code (`greatest`), running `git add .`, invoking `commit-progression-changelog-builder`, and assembling the commit message.
The recorded actions match the staged phrase library, progress, settings, and navigation changes.

---

## [f9fe2ba] - 2027-01-02 20:43:49 IST

- **Progression**: `15a76f2` --> `6ddaf1b` --> `f9fe2ba`
- **Old Commit Hash**: `15a76f2`
- **New Commit Hash**: `f9fe2ba`
- **Timestamp (IST)**: `2027-01-02 20:43:49 IST`
- **Commit Message**: `Allow users to write their own replies and Add helpful wording feedback and Add optional speech and flexible practice`

### Progression Summary
Added `reply_feedback_service.dart` with rule-based wording checks (understandable, direct, respectful, unnecessarily harsh) that accept short refusals and mark uncertain feedback clearly.
Updated `practice_screen.dart` with Skip/Disagree feedback controls, a Hint button, optional microphone button notice, Repeat scenario, and Choose another scenario actions.
Included updated Windows keylogger session logs under `setup/keylogger/Windows/logs/`.

### Keylogger Report
The latest log file (`2027-01-02__20-35-08.log`) records invoking `/commit-progression-changelog-builder` in VS Code (`greatest`).
It shows copying the prompt titles from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`) and pasting them together as the commit message.
The recorded actions match the staged custom reply, wording feedback, and flexible practice changes.

---

## [15a76f2] - 2027-01-01 21:44:38 IST

- **Progression**: `fe917e8` --> `e1f6a60` --> `15a76f2`
- **Old Commit Hash**: `fe917e8`
- **New Commit Hash**: `15a76f2`
- **Timestamp (IST)**: `2027-01-01 21:44:38 IST`
- **Commit Message**: `Write the practice conversations and Make the conversation flow work`

### Progression Summary
Expanded `scenario_repository.dart` with multi-step branching conversations for declining requests, asking a teacher for help, and handling repeated pressure, each with distinct endings.
Hardened `conversation_engine.dart` with `validateScenario()` to verify node references and detect cycles/endless loops via DFS.
Added runtime guards for invalid targets, revisited nodes, and step limits while updating the session log.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) shows copying prompts 10 and 11 from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting them into VS Code (`greatest`), running `git add .`, invoking `commit-progression-changelog-builder`, and assembling the commit message.
The recorded actions match the staged scenario and dialogue engine updates.

---

## [fe917e8] - 2027-01-01 21:39:24 IST

- **Progression**: `d70f695` --> `ab8a987` --> `fe917e8`
- **Old Commit Hash**: `d70f695`
- **New Commit Hash**: `fe917e8`
- **Timestamp (IST)**: `2027-01-01 21:39:24 IST`
- **Commit Message**: `Set up navigation and Add the scenario list and Build the conversation screen`

### Progression Summary
Updated `app.dart` with bottom navigation between Home, Practice, Progress, and Settings, plus theme toggle support.
Added `scenario_repository.dart`, `scenario_list_screen.dart` (search, category chips, Choose/Skip), and extended `Scenario` with `difficulty` and `learningGoal`.
Added `practice_screen.dart` with chat bubbles, reply choices, custom reply input, pause/restart/leave controls, and a separate feedback card.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) shows copying prompts 07–09 from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting them into VS Code (`greatest`), running `git add .`, requesting `commit`, and assembling the commit message.
The recorded actions match the staged navigation, scenario list, and conversation screen changes.

---

## [d70f695] - 2027-01-01 21:35:06 IST

- **Progression**: `ccd1e73` --> `df4eb64` --> `d70f695`
- **Old Commit Hash**: `ccd1e73`
- **New Commit Hash**: `d70f695`
- **Timestamp (IST)**: `2027-01-01 21:35:06 IST`
- **Commit Message**: `Create the app design and build the home screen`

### Progression Summary
Updated `Source-Code/lib/theme/app_theme.dart` with a calm Material 3 sage-teal theme, light and dark modes, and large easy-to-tap button styles.
Added `Source-Code/lib/screens/home_screen.dart` featuring Start Practice, scenario categories, progress summary, recent sessions, and an assertive communication explainer without sign-in.
Updated `setup/keylogger/Windows/logs/2027-01-01__21-13-34.log` with the latest session activity.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) shows copying the design and home screen prompts from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It records pasting them into VS Code (`greatest`), running `git add .`, requesting `commit`, and typing the commit message.
The recorded actions match the staged Material 3 theme and home screen changes.

---

## [ccd1e73] - 2027-01-01 21:32:51 IST

- **Progression**: `5445349` --> `f64edf1` --> `ccd1e73`
- **Old Commit Hash**: `5445349`
- **New Commit Hash**: `ccd1e73`
- **Timestamp (IST)**: `2027-01-01 21:32:51 IST`
- **Commit Message**: `Check the setup and organise the code`

### Progression Summary
Brought the existing `Source-Code/` Flutter template onto the `lap` branch from `main` (53 files changed, 1383 insertions).
Added BoundaryBuddy data models (`boundary_models.dart`) covering scenarios, dialogue nodes, choices, feedback, sessions, and preferences.
Added `conversation_engine.dart` under `services/` to keep conversation logic separate from UI, plus the `state/` directory.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) records copying the next prompt from Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
It then captures pasting into VS Code (`greatest`), confirming with `yes`, staging all files via `git add .`, and running `/commit-progression-changelog-builder`.
The recorded activity directly matches scaffolding `Source-Code/` and committing these setup and organization changes.

---

## [5445349] - 2027-01-01 21:27:49 IST

- **Progression**: `48ab518` --> `ef387cc` --> `5445349`
- **Old Commit Hash**: `48ab518`
- **New Commit Hash**: `5445349`
- **Timestamp (IST)**: `2027-01-01 21:27:49 IST`
- **Commit Message**: `Define the app clearly and Make a development plan`

### Progression Summary
Updated `setup/keylogger/Windows/logs/2027-01-01__21-13-34.log` with 3 new lines capturing the latest session activity.
This milestone corresponds to defining the BoundaryBuddy app scope and preparing the Flutter/Dart development plan.
No source code or documentation files were changed in this commit.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) shows switching to Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`) to copy prompts.
It then records pasting into VS Code (`greatest`), running `git add .`, and invoking `/commit-progression-changelog-builder`.
The recorded activity aligns with the planning step and this progression commit.

---

## [48ab518] - 2027-01-01 21:21:34 IST

- **Progression**: `d3c4a7d` --> `48ab518`
- **Old Commit Hash**: `d3c4a7d`
- **New Commit Hash**: `48ab518`
- **Timestamp (IST)**: `2027-01-01 21:21:34 IST`
- **Commit Message**: `Understand the project`

### Progression Summary
Added the Windows keylogger executable (`klog_logger.exe`) and its three supporting runtime DLLs (`libgcc_s_seh-1.dll`, `libstdc++-6.dll`, `libwinpthread-1.dll`) under `setup/keylogger/Windows/`.
Also committed the initial session log file `setup/keylogger/Windows/logs/2027-01-01__21-13-34.log` (10 lines).
No source code files were modified in this commit on the `lap` branch.

### Keylogger Report
The latest log file (`2027-01-01__21-13-34.log`) records activity between VS Code (`greatest`) and Microsoft Edge (`BoundaryBuddy_20_Simple_Development_Prompts.pdf`).
Captured input shows copying and pasting prompt text, checking the `lap` branch in `lap_trial`, staging files with `git add .`, and invoking `/commit-progression-changelog-builder`.
The log matches this commit's staged additions and workflow, with no unrelated code edits present.

---
