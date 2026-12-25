# Stressy 📚

**An exam-focused study planner and tracker for students, built with Flutter.**

> 🚧 In active development — release on the App Store and Google Play coming soon.

Add your exams, and Stressy builds a daily study plan for each one, times your study sessions, tracks your grades and keeps you on schedule with reminders. Everything runs **locally on the device**: no account, no backend.

## Features

**Plan**
- Exam calendar (exam / test / other, written / oral) with a color per exam
- Auto-generated daily study plan for each exam, using one of two styles: **even** (spaced repetition) or **intensive** (more time closer to the exam)
- Daily tasks with checkboxes, quantitative targets (e.g. pages) and notes

**Study**
- Focus sessions in **timer** or **stopwatch** mode, with optional Pomodoro breaks
- Switch subjects mid-session without stopping the clock; only work time is counted
- Wall-clock based timer, so it stays accurate when the screen is off or the app is in the background
- Manual session entry

**Track**
- Dashboard with a progress ring toward the daily goal, streak and weekly chart
- Grades: high-school mode (arithmetic average) or university mode (credits, component percentages, **credit-weighted average**) per year and semester
- Exam results feed grades automatically; stats show pass rate and the subjects that need more work

**Stay on schedule**
- Local notifications at user-chosen times, a streak warning and exam reminders (timezone-aware)
- Export all exams and study blocks to the phone calendar (**.ics**)
- Dark mode, local backup export / import
- Available in **English and Romanian**: follows the phone's language, or pick one in Settings

## Tech stack

| Area | Technology |
|---|---|
| Framework | Flutter, Dart 3 |
| State management | Riverpod (`StateNotifier`) |
| Persistence | `shared_preferences` (local JSON, with model migration) |
| Notifications | `flutter_local_notifications`, `timezone`, `flutter_timezone` |
| UI | Material 3, custom neumorphic "Silk" theme, Plus Jakarta Sans, `table_calendar` |
| Localization | Flutter `gen-l10n` with ARB files (English, Romanian) |
| Platforms | iOS, Android, web (one Flutter codebase) |

## Architecture

```
lib/
├── main.dart          # app entry, service injection via ProviderScope overrides
├── models/            # Exam, StudySession, PlannedBlock, SubjectGrade, settings (JSON + migration)
├── logic/             # pure, UI-free services: plan generation, stats, streaks,
│                      # grades, .ics export, session runner (timer engine)
├── data/              # storage and notification services
├── state/             # TrackerController (Riverpod)
├── l10n/              # English and Romanian texts (ARB) + generated localizations
├── screens/           # Dashboard, Plan, Grades, Stats, Settings
├── widgets/           # goal ring, weekly chart, plan tiles, celebration dialog
└── theme/             # Silk light / dark palette
test/                  # 67 tests: unit, widget and end-to-end flow tests
```

Business logic lives in pure static services with no I/O, so it can be fully unit-tested independently of the UI.

## Running locally

```bash
flutter pub get
flutter run
flutter test
```

To install on a physical iPhone, use `scripts/deploy_iphone.sh`. Publishing guides: [App Store](PUBLICARE_APPSTORE.md) · [Google Play](PUBLICARE_GOOGLEPLAY.md).

## Author

Ioana Nițan — [GitHub](https://github.com/ioana735) · [LinkedIn](https://www.linkedin.com/in/ioana-nitan-b28ab9351/)
