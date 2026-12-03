# Travel Wrapped

**Your trips, wrapped.** A Flutter app for iOS and Android that will turn your travel photos into
a world map of the countries you've visited, a set of travel stats and a short story for each
country, in the order you visited them.

> 🚧 **Work in progress.** So far the app has its design system, the Welcome, Permission, Loading
> and Your Countries screens, and the on-device photo scan behind them. The map, stories and
> stats are not built yet.

## The idea

1. You choose photos from your gallery.
2. The app reads each photo's **date** and **GPS location**, not the image content.
3. The locations are grouped by country and plotted on a world map.
4. You get your "Wrapped": countries, trips, first and latest visits, and a story per country.

## Privacy principles

These are design rules the app is being built around:

- **Photos never leave the device.** At most, only dates and coordinates will ever be sent anywhere.
- The app stores **references** to gallery photos (asset IDs), never copies of the images.
- Photo permission is requested only after a screen explaining why, never on app start.
- All photo access goes through a single `PhotoRepository` interface, so another source
  (e.g. cloud) can be added later.
- The **home location** detected from your photos never leaves the device and will never appear
  on the Share card, not even the city.
- Countries are looked up from border data bundled with the app, without a network call.

## Progress

| Screen | Status |
| --- | --- |
| Welcome | ✅ UI done |
| Permission explanation | ✅ UI done |
| Loading / import | ✅ UI done |
| Your Countries (confirm home and trips) | ✅ UI done |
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
| State management | flutter_bloc (Cubit) | In use |
| Models | freezed + json_serializable | In use |
| Error handling | fpdart (`Either<Failure, T>`) | In use |
| Photos | photo_manager | In use |
| Saved choices | shared_preferences | In use |
| Map | flutter_map + OpenStreetMap | Planned |

## Architecture

The app follows Clean Architecture, and the domain layer does not depend on the other two.

```
Presentation  →  Domain  ←  Data
```

What exists today:

```
lib/
├── core/           # theme, constants, DI, errors, router
├── data/           # photo library, country borders, saved choices
├── domain/         # entities, repository interfaces, use cases
└── presentation/   # shared widgets and features: welcome, permission, loading, your_countries
```

Scan results are kept in memory for now, so they are cleared when the app restarts.

All colors, fonts, spacing and radii come from a central theme (`lib/core/theme`,
`lib/core/constants`), and widgets use those instead of hardcoded values.

## Getting started

The Flutter version is pinned with [FVM](https://fvm.app).

```bash
fvm install
fvm flutter pub get
fvm flutter run
```

Building for iOS needs **Xcode 16.3 or newer** (Swift 6.1), because of `shared_preferences_foundation`.

## Author

Built by [Shakhnoza Y](https://github.com/noza0727).
