# Travel Wrapped

**Your trips, wrapped.** A Flutter app for iOS and Android that will turn your travel photos into
a world map of the countries you've visited, a set of travel stats and a short story for each
country, in the order you visited them.

> 🚧 **Early work in progress.** So far the app has its design system (theme, colors, fonts,
> spacing), a set of shared widgets and the Welcome screen. Photo import, the map and the stats
> are not built yet.

## The idea

1. You choose photos from your gallery.
2. The app reads each photo's **date** and **GPS location**, not the image content.
3. The locations are grouped by country and plotted on a world map.
4. You get your "Wrapped": countries, trips, first and latest visits, and a story per country.

## Privacy principles

These are design rules the app is being built around:

- **Photos never leave the device.** At most, only dates and coordinates will ever be sent anywhere.
- The app will store **references** to gallery photos (asset IDs), never copies of the images.
- Photo permission will be requested only after a screen explaining why, never on app start.
- All photo access will go through a single `PhotoRepository` interface, so another source
  (e.g. cloud) can be added later.

## Progress

| Screen | Status |
| --- | --- |
| Welcome | ✅ UI done |
| Permission explanation | ⏳ Next |
| Loading / import | ⏳ Planned |
| Home: world map | ⏳ Planned |
| Country story | ⏳ Planned |
| Photos missing location | ⏳ Planned |
| Wrapped stats | ⏳ Planned |
| Share card | ⏳ Planned |

## Tech stack

| Concern | Choice | Status |
| --- | --- | --- |
| Framework | Flutter (iOS & Android) | In use |
| Navigation | go_router | In use |
| Dependency injection | get_it | In use |
| State management | flutter_bloc (Cubit) | Planned |
| Models | freezed + json_serializable | Planned |
| Error handling | fpdart (`Either<Failure, T>`) | Planned |
| Photos | photo_manager | Planned |
| Map | flutter_map + OpenStreetMap | Planned |

## Architecture

The app follows Clean Architecture, and the domain layer will not depend on the other two.

```
Presentation  →  Domain  ←  Data
```

What exists today:

```
lib/
├── core/           # theme, constants, DI, router
└── presentation/   # shared widgets and features/welcome
```

The `domain/` and `data/` layers will be added with photo import.

All colors, fonts, spacing and radii come from a central theme (`lib/core/theme`,
`lib/core/constants`), and widgets use those instead of hardcoded values.

## Getting started

The Flutter version is pinned with [FVM](https://fvm.app).

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

## Author

Built by [Shakhnoza Y](https://github.com/noza0727).
