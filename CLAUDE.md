# Sahih Azkar (صحيح الأذكار) — Project AI Rules

Follow the global Flutter rules at `/Users/mostafasamy/work/ai config/claude/CLAUDE.md` and the UI skill at `/Users/mostafasamy/work/ai config/claude/skills/flutter-ui/SKILL.md`.

## Project Context
- **App:** Sahih Azkar (`sahih_azkar`), offline-first Arabic (RTL) Islamic companion app (content by Sheikh Dr. Waleed bin Ameen Al-Rifaee).
- **Flutter SDK:** FVM `3.38.0` (`fvm flutter ...`).
- **Specs:** `/Users/mostafasamy/work/specs-projects/specs/` (`001` baseline, `002` books, `003` search books, `004` prayer reliability, `005` calendar, `006` new UI redesign).
- **UI Paradigm:** **Paradigm A — المحراب الحي (Living Timeline)** (Warm Parchment & Sanctuary Emerald light theme + Night dark theme). See `skills/flutter-ui/references/design-tokens.md`.

## Approved Packages (do not introduce alternatives)
- State: `flutter_bloc` + `equatable`
- DI: `get_it`
- Functional errors: `dartz`
- Storage: `shared_preferences`
- Network: `http` + `internet_connection_checker`
- Location / Quran / Audio / Notifications: `geolocator`, `geocoding`, `quran`, `audioplayers`, `vibration`, `flutter_local_notifications`

## Feature Flags (`lib/core/feature_flags.dart`)
- `calendarEnabled` (owned by spec `005`)
- `booksEnabled` (owned by spec `002`)
- `prayerReliabilityEnabled` (owned by spec `004`)
Keep unfinished modules hidden behind these flags until their spec lands.

## Commands
- Generate l10n: `fvm flutter gen-l10n`
- Analyze: `fvm flutter analyze`
- Test: `fvm flutter test`
- Keep `lib/web/` untouched unless explicitly asked.
