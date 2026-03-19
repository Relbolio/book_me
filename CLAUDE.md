# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

BookMe is a Flutter mobile application (iOS/Android) for booking and appointment scheduling across 9 business sectors (Hôtellerie, Restauration, Médical, Beauté, Sport, Formation, Conseil, Services, Tourisme). The app supports French (default) and English via Flutter's built-in l10n system. Code identifiers are in English. Current version is Commercial V1 (consolidated V1 MVP + V2 Intermédiaire).

## Common Commands

```bash
# Run the app
cd book_me && flutter run

# Code generation (Freezed models + JSON serialization)
cd book_me && dart run build_runner build --delete-conflicting-outputs

# Run tests
cd book_me && flutter test

# Run a single test
cd book_me && flutter test test/path_to_test.dart

# Analyze code
cd book_me && flutter analyze

# Generate localization files (after editing ARB files)
cd book_me && flutter gen-l10n

# Get dependencies
cd book_me && flutter pub get
```

## Architecture

The Flutter source lives in `book_me/lib/` and follows **MVVM + Repository pattern** with feature-driven organization:

- **`config/`** — Theme (colors, dimensions, text styles), routes (GoRouter), constants (Firestore paths, business limits)
- **`core/`** — Extensions (incl. `context.l10n`), validators, formatters, typed exceptions (sealed classes), Firebase singleton providers
- **`l10n/`** — ARB translation files (`app_fr.arb`, `app_en.arb`) + generated `AppLocalizations` classes
- **`data/Datamodel/`** — Freezed immutable models + domain enums (all code-generated via build_runner)
- **`services/`** — Stateless data access layer: Firestore, Auth, Storage, Payment, Notification, Sharing services
- **`shared/`** — Reusable UI components (all prefixed `Bm*`): buttons, inputs, cards, feedback, layout, media, rating, calendar, dialogs
- **`features/`** — Feature modules each containing `providers/` (Riverpod state management) and `presentation/` (screens + widgets): auth, creator, booker, notifications

## Key Technical Decisions

- **State management**: flutter_riverpod with **manual syntax only** (no codegen — disabled due to analyzer ^9 incompatibility with flutter_test in SDK 3.38.7). **Important**: `AsyncValue.valueOrNull` does not exist in flutter_riverpod 3.x — use `.value` instead (returns `null` when loading/error)
- **Routing**: go_router with deep linking (Universal Links / App Links)
- **Backend**: Firebase (Firestore, Auth, Storage, FCM). Firebase init is currently commented in main.dart pending FlutterFire CLI setup
- **Payment**: Mobile Money (Orange, MTN, Wave) + Card (Visa/MC). Commission: 8% booking + 1.5% payout
- **Internationalization**: Flutter l10n with ARB files. French (default) + English. Config in `book_me/l10n.yaml`. Template is `app_fr.arb`. Access via `context.l10n.key` (extension in `context_ext.dart`). Run `flutter gen-l10n` after editing ARB files

## Conventions

- **File naming**: `snake_case.dart`
- **Shared widgets**: Always prefixed `Bm*` (e.g., `BmPrimaryButton`, `BmTextField`)
- **Const constructors**: Required everywhere
- **File size**: Max ~100 lines per file; extract into smaller units if larger
- **Logic isolation**: No business logic in widgets — use providers
- **Language**: English for code identifiers, comments in French
- **Internationalization**: All user-facing strings must go through ARB files (`lib/l10n/app_fr.arb` + `app_en.arb`), never hardcoded. Use `context.l10n.keyName` to access translations. When adding a new string, add it to both ARB files and run `flutter gen-l10n`

## Critical Rules

1. **Respect the project architecture** — Always follow the layered structure (config → core → data → services → shared → features). Do not bypass layers or put logic in the wrong place.
2. **Consult user stories before implementing** — Before implementing any feature, always read the relevant user story in `userStories/` (indexed in `userStories/00_INDEX.md`) to ensure coherence with the application's specifications.
3. **Check shared components before creating new ones** — Before creating a new widget, verify it doesn't already exist in `shared/widgets/`. If a new component is generic enough, add it to the shared library with `Bm` prefix rather than keeping it feature-local. Also consider whether it should be part of the theme system (`config/theme/`) instead.
4. **Never hardcode user-facing strings** — All text visible to the user must be defined in `lib/l10n/app_fr.arb` and `lib/l10n/app_en.arb`, then accessed via `context.l10n.keyName`. When implementing a feature, always add new translation keys to both ARB files and run `flutter gen-l10n` to regenerate `AppLocalizations`.
5. **Delegate all UI work to the `design-ui` agent** — For any task involving UI implementation (creating/modifying widgets, screens, theme, shared components, or any visual element), always use the `design-ui` agent (`.claude/agents/design-ui-v1.md`). This agent is the sole authority on the design system, theme configuration (dark + light mode), wireframe-to-Flutter translation, and `Bm*` component creation. Never create or modify UI components, theme files, or visual styling without going through this agent.
6. **Delegate all image generation to the `nanobana-expert` agent** — For any task requiring AI-generated images (illustrations, backgrounds, icons, splash screens, placeholders, marketing assets), use the `nanobana-expert` agent (`.claude/agents/nanobana-expert-v1.md`) or the `/nanobana` skill. This agent uses Google's Nano Banana models via OpenRouter to generate high-quality images with optimized prompts. The `design-ui` agent automatically delegates to `nanobana-expert` when it needs image assets for its UI work.
7. **Keep data model documentation in sync** — When modifying any file in `data/Datamodel/` (models, enums, sector configs) or `config/constants/firestore_paths.dart`, always update `specs/BOOKME_DATA_MODEL.md` to reflect the changes (new fields, renamed fields, new models, new enums, changed relations). This documentation is the single source of truth for the data model and must stay accurate for future evolutions and migrations.

## Documentation

- `specs/BOOKME_ARCHITECTURE.md` — Full architecture reference
- `specs/BOOKME_SPECS.md` — Business specifications
- `specs/BOOKME_DEPENDENCIES.md` — Dependency choices and rationale
- `specs/BOOKME_DATA_MODEL.md` — Complete data model documentation (models, enums, relations, Firestore paths, sector configs)
- `userStories/` — 25 user stories (01–25) covering all features by priority
- `wireframes/` — HTML wireframes (creator, booker mobile, booker web)
- `ROADMAP.md` — 3-phase versioning plan (V1 MVP → V2 Intermédiaire → V3 Optimale)
