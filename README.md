# Travel Wrapped

**Your trips, wrapped.** Pick your travel photos and Travel Wrapped turns them into a world
map of the countries you've visited, a set of travel stats and a short story for each country,
in the order you visited them.

> 🚧 **Work in progress.** The theme, shared widgets and Welcome screen are done. The other
> screens are being built one at a time.

## How it works

1. You choose photos from your gallery.
2. The app reads each photo's **date** and **GPS location**. It never reads the image itself.
3. The locations are grouped by country and plotted on the world map.
4. You get your "Wrapped": countries, trips, first and latest visits, and a story per country.

## Privacy first

- **Photos never leave the device.** At most, only dates and coordinates are ever sent anywhere.
- The app stores **references** to gallery photos (asset IDs), never copies of the images.
- Photo permission is requested only after a screen explaining why, never on app start.
- All photo access goes through a single `PhotoRepository` interface, so another source
  (e.g. cloud) can be added later without touching the rest of the app.

## Screens

| Screen | Status |
| --- | --- |
| Welcome | ✅ Done |
| Permission explanation | ⏳ Planned |
| Loading / import | ⏳ Planned |
| Home: world map | ⏳ Planned |
| Country story | ⏳ Planned |
| Photos missing location | ⏳ Planned |
| Wrapped stats | ⏳ Planned |
| Share card | ⏳ Planned |

## Tech stack

| Concern | Choice |
| --- | --- |
| Framework | Flutter (iOS & Android) |
| State management | flutter_bloc (Cubit) |
| Navigation | go_router |
| Dependency injection | get_it |
| Models | freezed + json_serializable |
| Error handling | fpdart (`Either<Failure, T>`) |
| Photos | photo_manager |
| Map | flutter_map + OpenStreetMap |

## Architecture

The app uses Clean Architecture with three layers. The domain layer has no dependencies on the
other two.

```
Presentation  →  Domain  ←  Data
```

```
lib/
├── core/           # theme, constants, DI, router, errors
├── domain/         # entities, repository interfaces, use cases
├── data/           # models, data sources, repository implementations
└── presentation/   # shared widgets and features/<feature>/{bloc,pages,widgets}
```

All colors, fonts, spacing and radii come from a central theme (`lib/core/theme`,
`lib/core/constants`), so no widget has hardcoded values.

## Getting started

The Flutter version is pinned with [FVM](https://fvm.app).

```bash
fvm install
fvm flutter pub get
fvm dart run build_runner build --delete-conflicting-outputs
fvm flutter run
```

## Author

Built by [Shakhnoza Y](https://github.com/noza0727).
