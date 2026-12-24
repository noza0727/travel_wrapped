/// The tunable rules that decide what counts as home, a trip and a place.
///
/// All in one place so they can be changed together, and later fetched
/// from remote config (Firebase Remote Config or the backend / Supabase):
/// see "Trip rules" in docs/backend-migration.md. Until then the app
/// always uses [defaults].
///
/// Code reads [current]. A remote value is applied by calling [use] once at
/// startup, before the photo scan builds trips, so one scan never mixes two
/// sets of rules.
class TripRules {
  /// Creates a set of rules.
  const TripRules({
    required this.homeRadiusKm,
    required this.minHomeDays,
    required this.minHomeSpanDays,
    required this.newTripGapDays,
    required this.sameAreaKm,
    required this.sameAreaGapDays,
    required this.outingMaxKm,
    required this.outingMaxDays,
    required this.livedInMinDays,
    required this.livedInMinSpanDays,
    required this.newPlaceKm,
    required this.daySplitKm,
    required this.flightMinKm,
    required this.layoverMaxDays,
    required this.layoverMaxPhotos,
    required this.coastToleranceDeg,
  });

  /// The rules the app ships with.
  static const defaults = TripRules(
    homeRadiusKm: 50,
    minHomeDays: 10,
    minHomeSpanDays: 60,
    newTripGapDays: 10,
    sameAreaKm: 100,
    sameAreaGapDays: 30,
    outingMaxKm: 150,
    outingMaxDays: 2,
    livedInMinDays: 30,
    livedInMinSpanDays: 180,
    newPlaceKm: 15,
    daySplitKm: 50,
    flightMinKm: 700,
    layoverMaxDays: 1,
    layoverMaxPhotos: 5,
    coastToleranceDeg: 0.5,
  );

  static TripRules _current = defaults;

  /// The rules in use.
  static TripRules get current => _current;

  /// Switches to [rules], e.g. values from remote config. Call it at
  /// startup, before the scan; tests use it too (reset with [defaults]).
  static void use(TripRules rules) => _current = rules;

  // Home

  /// Photos within this distance of home count as "at home"; anything
  /// farther is away, i.e. part of a trip.
  final double homeRadiusKm;

  /// Home needs photos on at least [minHomeDays] different days, spread
  /// over at least [minHomeSpanDays] days, so a long holiday is never
  /// taken for home.
  final int minHomeDays;
  final int minHomeSpanDays;

  // Trips

  /// Away photos [newTripGapDays] or more days apart start a new trip,
  /// unless they are within [sameAreaKm] of each other (e.g. a quiet week
  /// during a long stay). [sameAreaGapDays] or more days apart always
  /// start a new trip.
  final int newTripGapDays;
  final double sameAreaKm;
  final int sameAreaGapDays;

  /// A trip that never goes farther than [outingMaxKm] from home and lasts
  /// at most [outingMaxDays] days is an outing (a day out to the lake, a
  /// weekend at the mountains), not a trip: no pins, no recap. Only
  /// inside the home country: a day over a nearby border is a trip.
  final double outingMaxKm;
  final int outingMaxDays;

  /// A ~10 km area with photos on [livedInMinDays] different days, spread
  /// over [livedInMinSpanDays] days, is a place the user lived: it ends
  /// trips like home does and is never a trip place.
  final int livedInMinDays;
  final int livedInMinSpanDays;

  // Places within a trip

  /// A day's photos farther than this from the current place's center
  /// start a new place of the trip.
  final double newPlaceKm;

  /// A single day whose photos form two groups this far apart is split
  /// into two places (e.g. a travel day).
  final double daySplitKm;

  /// Legs between places longer than this are drawn as flights; shorter
  /// ones as road.
  final double flightMinKm;

  /// A place of at most [layoverMaxDays] days and [layoverMaxPhotos]
  /// photos counts as a layover (e.g. an airport), not a real place.
  final int layoverMaxDays;
  final int layoverMaxPhotos;

  // Countries

  /// Photos off the coast, or on small islands missing from the bundled
  /// borders, count for the nearest country within this many degrees
  /// (~55 km). Measured worst case for popular islands: 0.33°.
  final double coastToleranceDeg;
}
