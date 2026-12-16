# Travel Wrapped — Claude Instructions

## What this app is

A travel app for iOS and Android. The user picks their travel photos; the  app reads each
photo's date and GPS location, fills a world map with the visited countries, shows travel
stats ("Wrapped"), and writes a short story per country in date order.

**Current phase:** UI from the Claude Design handoff + local photo import. No backend yet.

## Flutter

- Always run Flutter through fvm: `fvm flutter ...`, `fvm dart ...`. Never call plain `flutter`.
- Target: Flutter 3.50.0 (pinned with fvm).
- Platforms that matter: iOS and Android. Ignore web, macOS, Windows, Linux.

## Stack

| Concern | Choice |
| --- | --- |
| State | flutter_bloc (Cubit by default, Bloc only when needed) |
| Navigation | go_router |
| DI | get_it |
| Models | freezed + json_serializable |
| Errors | fpdart `Either<Failure, T>` |
| Equality | equatable |
| Photos | photo_manager (date + GPS from the gallery) |
| Map | flutter_map with OpenStreetMap tiles |
| Local storage | not chosen yet — ask before adding |
| Backend (later phase) | Supabase + Python FastAPI — do not write network code until asked |
| Place names (temporary) | `geocoding` package on device; moves to the backend later |

## Packages

- `pubspec.yaml` is the only source of truth for versions. Don't write versions anywhere else.
- **Never add, remove or major-upgrade a package without asking me first.**
- Never use Provider, Riverpod or setState for business logic.

## Detailed rules

Topic rules live in `.claude/rules/` and load automatically when you edit matching files:
bloc-state-management, clean-architecture, dependency-injection, navigation, theming, widgets.

## Folder structure

```
lib/
├── core/
│   ├── constants/     # AppColors, AppSizes, AppStrings, AppIcons
│   ├── di/            # get_it setup
│   ├── errors/        # Failure classes, AppException
│   ├── extensions/
│   ├── router/        # GoRouter config, route constants
│   ├── theme/         # AppTheme, TextStyles
│   └── utils/
├── data/
│   ├── datasources/   # local only for now (photo library, local storage)
│   ├── models/
│   └── repositories/
├── domain/
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── presentation/
│   ├── common/        # shared widgets
│   └── features/<feature>/{bloc,pages,widgets}/
└── main.dart
```

Layer rule: Presentation → Domain ← Data. `domain/` imports nothing from `data/` or `presentation/`.

## Design

- The design comes from the Claude Design handoff bundle. Match it closely.
- All colors, fonts, spacing and radii live in `core/theme` and `core/constants`. Nothing hardcoded in widgets.
- Build the theme first, then shared widgets, then **one screen at a time — stop after each screen for my review.**
- Screens: Welcome, Permission, Loading, Home/Map, Country, Missing location, Wrapped stats, Share card.

## Privacy (non-negotiable)

- Photos never leave the device. Only dates and coordinates may ever be sent anywhere.
- Store references to gallery photos (asset IDs), never copies of the images.
- All photo access goes through one `PhotoRepository` interface, so a cloud source can be added later.
- Ask for photo permission only after an explanation screen, never on app start.
- The detected home location never leaves the device and never appears on the Share card (not even the city).

## Backend later (temporary on-device stand-ins)

The backend comes later. Until then some things that belong on a server live on the phone.
Every one of them is listed in `docs/backend-migration.md`.

- Whenever you add on-device storage, a cache, or a device-side stand-in for a server feature
  (e.g. on-device geocoding), add or update its entry in `docs/backend-migration.md` in the same change.
- Put such code behind a repository / data source, so moving it to the backend means swapping one data source.
- When the backend work starts, go through that file first.
- The privacy rules above still apply: photos and anything about home never go to the backend.

## Code quality

- `fvm flutter analyze` must pass with zero warnings before finishing any task
- `snake_case.dart` files, `PascalCase` classes
- Imports use full package paths (`package:travel_wrapped/...`), never relative `../` paths. Enforced by the `always_use_package_imports` lint. (`part` directives stay relative.)
- Max 300 lines per file, max 80 lines per `build()` method
- No commented-out code
- One-line doc comment on every public class and method in `domain/`

## New feature checklist

1. Entity → `domain/entities/`
2. Repository interface → `domain/repositories/`
3. Use case(s) → `domain/usecases/`
4. Model → `data/models/`
5. DataSource → `data/datasources/`
6. Repository impl → `data/repositories/`
7. Register → `core/di/injection.dart`
8. Cubit/Bloc + State → `presentation/features/<feature>/bloc/`
9. Widgets → `presentation/features/<feature>/widgets/`
10. Page → `presentation/features/<feature>/pages/`
11. Route → `core/router/app_router.dart`

## Commands

```
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter analyze
fvm flutter test
fvm flutter run
```
