# Backend migration notes

The app has no backend yet (Supabase + FastAPI come later). Some features use a
temporary on-device stand-in instead. This file lists each one, so that when
backend work starts nothing is forgotten.

**Keep it current:** whenever code adds on-device storage, a cache, or a
device-side substitute for something that belongs on a server, add or update an
entry here in the same change.

## What may and may not go to the backend

- **May:** dates, coordinates of places *away from home*, country codes, the
  user's choices (shown/hidden countries, sort orders), derived stats.
- **Never:** photos or image bytes (thumbnails included), and the user's home
  location in any form: its coordinates, city, country label, or anything that
  reveals it. That includes the departure point of journeys.
- **Device-only by nature:** gallery asset IDs only mean something on the
  phone that made them. Sync them only with care (e.g. for backup on the same
  device), never as a way to show photos elsewhere.

## Items to move or decide

### 1. Place names (reverse geocoding)

- **Now:** the `geocoding` package (Apple / Google platform geocoders) names
  journey stops on the phone. Results are cached on the device in
  `shared_preferences`, keyed by rounded coordinates. Home is never looked up.
- **Later:** a backend endpoint that takes a batch of stop coordinates and
  returns place names (e.g. FastAPI + an offline city database or a geocoding
  service). Gives the same names on iOS and Android and avoids Apple's
  rate limit.
- **To do then:** replace the geocoding data source behind `PlaceLabel`,
  drop the `geocoding` package and the on-device name cache, and keep the
  rule that home coordinates are never sent.
- **Known problem with today's names:** in places like Bali, Apple's
  "locality" is the official village (desa/kelurahan), so a photo in Ubud is
  named after a village such as Peliatan or Kedewatan, and "Ubud" or "Amed"
  rarely show. Ubud is a district and its town; Amed is an informal name for
  a strip of coast across several villages (Purwakerthi, Bunutan), so no
  official source names a point "Amed".
- **Planned fix 1: name places after a well-known town nearby.**
  - Data: GeoNames `cities500` (CC BY 4.0; the app must show a credit such
    as "Place names: GeoNames"). Keep towns of 1,000+ people plus admin
    seats (`PPLC`, `PPLA`, `PPLA2`, `PPLA3`); drop gone places (`PPLQ`,
    `PPLH`, `PPLW`, `PPLCH`). That is ~172k towns, ~5 MB as plain text
    (name, lat, lon, population). It has Ubud, Sanur, Lovina, Munduk,
    Sidemen, Nusa Dua and Jimbaran; it does not have Amed, Canggu or
    Seminyak.
  - Rule: of the towns within 10 km, take the highest
    `log10(population) − 0.5 × distance in km` (admin seats without a
    population count as 1,000). Bigger towns win, but distance counts, so
    Sanur beats Denpasar next door and Ubud beats the village it sits in.
    No town within 10 km: keep the geocoder's name.
  - Same name twice: if two different places of one trip get the same
    town, show the geocoder's local name after a comma ("Ubud, Peliatan").
    Skip it when that local name is the same as the town's.
  - Where: best done on the backend, which avoids adding ~5 MB to the app
    and works the same on iOS and Android. If it has to ship before the
    backend, bundle the file as an asset behind a data source (like
    `assets/geo/map_details.json`, with a build script in `tool/geo/`),
    load it lazily in an isolate, and index it by a ~0.1° grid. This also
    names places offline.
- **Planned fix 2: let the user rename a place.** Tap a place in the
  "Your places" list and type a name (e.g. "Amed"). Store renames on the
  device keyed by rounded coordinates, like the name cache, and prefer them
  over any looked-up name. This is the only way to get informal names like
  Amed or Canggu right. Later, sync renames with the account (they are
  coordinates + text, never near home).

### 2. Trip preferences (`trip_preferences_v1` in `shared_preferences`)

- **Now:** shown/hidden countries and "include home" are stored on the phone.
- **Later:** sync `countryChoices` and `includeHome` to the user's account so
  they survive a reinstall or a new phone.
- **Stays on device:** `confirmedHome` and `homeRejected`. Home never leaves
  the phone.

### 3. Story edits (`story_edits_v1` in `shared_preferences`)

- **Now:** per-country cover and story photo choices, stored as gallery asset
  IDs on the phone.
- **Later:** decide whether to sync. Asset IDs are device-specific, so syncing
  only helps on the same phone (backup), not across devices.

### 4. Library scan and journeys

- **Now:** the scan result (`LibraryScan`) lives in memory only
  (`ScanMemoryDataSource`) and is rebuilt on each launch. Journeys, visits and
  stats are computed on the phone, including the Recap numbers
  (`GetTravelRecapUseCase` / `RecapBuilder`: days, countries, distance,
  cities, biggest trip, busiest day, photo hours, favourite spot). Home is
  never a recap place, city, country, day or photo. The way there from home
  counts towards distance and flights (the way back is not known); the
  biggest trip is drawn, and its km counted, without it. Recap
  cities with the same place name in the same country are merged (a place
  with no name yet joins a city within `newPlaceKm`), so its names come through the
  same `GetPlaceNamesUseCase` as the map (item 1).
- **Later:** choose local storage for the photo index (asset IDs, dates,
  coordinates stay on the device). Decide whether the backend should store
  away-from-home stops and stats (dates + coordinates only, no home, no
  departure legs) for features like sharing or a web view.

### 5. Trip rules → remote config (`lib/core/config/trip_rules.dart`)

- **Now:** every threshold that decides home, trips and places lives in
  one class, `TripRules`, with built-in `defaults`. Code reads
  `TripRules.current`; nothing is fetched yet.

  | Key | Default | Meaning |
  | --- | --- | --- |
  | `homeRadiusKm` | 50 | Within this of home is "at home"; farther is a trip |
  | `minHomeDays` / `minHomeSpanDays` | 10 / 60 | Photo days (and their span) needed to call a place home |
  | `newTripGapDays` | 10 | A gap this long between away photos starts a new trip… |
  | `sameAreaKm` | 100 | …unless both sides are this close (a quiet week on a long stay) |
  | `sameAreaGapDays` | 30 | A gap this long always starts a new trip |
  | `outingMaxKm` / `outingMaxDays` | 150 / 2 | A trip that stays this close to home, in the home country, and is this short is an outing (day out, weekend away), not a trip: no pins, not in the recap |
  | `livedInMinDays` / `livedInMinSpanDays` | 30 / 180 | A place with this many photo days (over this span) is somewhere the user lived, not a trip place |
  | `newPlaceKm` | 15 | A day this far from the current place starts a new place of the trip |
  | `daySplitKm` | 50 | One day with two photo groups this far apart becomes two places |
  | `flightMinKm` | 700 | Legs longer than this are flights |
  | `layoverMaxDays` / `layoverMaxPhotos` | 1 / 5 | A place this small is a layover (e.g. an airport) |
  | `coastToleranceDeg` | 0.5 | Photos off the coast count for the nearest country within this |

- **Later:** fetch these from remote config, so they can be tuned without
  an app release: Firebase Remote Config, or a Supabase table / FastAPI
  endpoint once the backend exists. Adding Firebase is a new package: ask
  first.
- **To do then:**
  - Add a data source + repository that fetch the values, and a model in
    `data/models/` that parses them (entities stay JSON-free). Each key
    falls back to its default when missing or out of range, so a bad
    remote value can never break trip detection.
  - Keep the last fetched values on the device and start with those;
    fetch in the background with a short timeout and fall back to the
    cached or default values when offline.
  - Apply them with `TripRules.use(...)` at startup, **before** the photo
    scan builds trips, so one scan never mixes two sets of rules. Trips are
    rebuilt on every launch today, so new values apply on the next launch.
  - Guard `homeRadiusKm` with a sensible minimum: it is also the privacy
    filter that keeps points near home from being sent for naming.
- **Privacy:** these are the same for every user and say nothing about
  them; fetching them sends nothing about the user's photos or home.

### 6. Map pin photos (`pin_photos_v1` in `shared_preferences`)

- **Now:** in a place's gallery the user can long-press a photo (or tap the
  pin button in the full-screen viewer) to show it on that place's map pin.
  The choice is saved on the phone as a list of gallery asset IDs, newest
  last (`PinPhotoRepositoryImpl` → `PreferencesDataSource.readPinPhotos` /
  `writePinPhotos`). Nothing is copied: only the ID.
- **Keyed by the photo, not the place:** a place has no lasting ID (stops are
  rebuilt from the photos on every launch, and a rule change can merge or
  split them), so `PinPhotoChoices.forPlace` simply picks the newest chosen
  ID among the place's photos. If the photo is deleted, or ends up in another
  place, the pin falls back to the automatic pick. Choosing again for a place
  drops its older choices, so the list stays one ID per place.
- **Later:** to sync, swap the data source behind `PinPhotoRepository`; the
  domain and UI don't change. But asset IDs are device-specific: syncing raw
  IDs only helps a backup/restore on the same phone. To follow the user to a
  new phone, store a portable photo identity instead (date taken to the
  second + coordinates, maybe pixel size) and match it back to the local
  gallery on each device. Date + coordinates are allowed to leave the phone;
  the photo itself never does.
- **Privacy:** pins never sit at home (home is never shown), so these never
  point at home. Still, before syncing, drop any choice whose photo is
  within the home radius, as the place-name filter does.

## Stays on the device (no move needed)

### 7. Base map data (`assets/geo/countries.json`, `assets/geo/map_details.json`)

- **Now:** the Map tab draws its own map from bundled Natural Earth data
  (public domain): country shapes, plus country / city / sea / lake names,
  rivers and lakes. No tiles, no network, no account or key.
- **Why it stays:** it is public data, the same for every user, and says
  nothing about them. Moving it to a server would only add a network call.
- **To rebuild or update** (borders and names change now and then): download
  the Natural Earth GeoJSON files and run `tool/geo/build_map_details.py`;
  the steps are in that script's header. `countries.json` came from the same
  Natural Earth 1:50m data.
- **If street-level detail is wanted later:** an online tile layer could go
  on top, e.g. OpenFreeMap (free, production use allowed, no key; needs a
  vector-tile package). Not `tile.openstreetmap.org`: its usage policy
  forbids app traffic like ours. Tile requests reveal the map area being
  looked at, so never centre the map on home when tiles are on, and keep the
  bundled map as the offline fallback.
