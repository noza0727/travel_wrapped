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
  stats are computed on the phone.
- **Later:** choose local storage for the photo index (asset IDs, dates,
  coordinates stay on the device). Decide whether the backend should store
  away-from-home stops and stats (dates + coordinates only, no home, no
  departure legs) for features like sharing or a web view.
