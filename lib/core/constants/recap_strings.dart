import 'package:travel_wrapped/core/constants/app_strings.dart';

/// Every text of the "Wrapped" recap.
class RecapStrings {
  RecapStrings._();

  static String _count(int n, String noun, {String? plural}) =>
      '${AppStrings.grouped(n)} ${n == 1 ? noun : plural ?? '${noun}s'}';
  static String _word(int n, String one, String many) => n == 1 ? one : many;

  // Days
  static const title = 'Your travels, wrapped 🎁';
  static String daysWord(int n) => _word(n, 'day', 'days');
  static const onTheRoad = 'on the road ☀️';
  static String acrossTrips(int trips, int? since) =>
      'across ${_count(trips, 'trip')}${since == null ? '' : ' since $since'}';

  // Countries
  static String countriesWord(int n) => _word(n, 'country', 'countries');
  static const onYourMap = 'on your map 🗺️';
  static String moreFlags(int n) => '+$n';
  static String countryTag(String flag, String name) => '$flag $name';

  // Distance
  static const kmWord = 'km';
  static const travelled = 'travelled ✈️';

  /// Under one lap as a percent, never "0%" or a rounded-up "100%".
  static String aroundEarth(double laps) => laps < 0.995
      ? "That's ${(laps * 100).round().clamp(1, 99)}% of the way around "
            'the Earth'
      : "That's ${laps.toStringAsFixed(1)}× around the Earth";
  static String flights(int n) => '✈️ ${_count(n, 'flight')}';
  static String roadTrips(int n) => '🚗 ${_count(n, 'road trip')}';

  // Cities
  static String citiesWord(int n) => _word(n, 'city', 'cities');
  static String inCountries(int n) =>
      'in ${_count(n, 'country', plural: 'countries')}';
  static String moreCities(int n) =>
      '+ ${_count(n, 'more city', plural: 'more cities')}';
  static String city(String flag, String name) => '$flag $name';
  static String cityDays(int n) => _count(n, 'day');

  // Biggest trip
  static const biggestTrip = 'Your biggest trip 🧭';
  static String tripDays(int n) => '📅 ${_count(n, 'day')}';
  static String tripPlaces(int n) => '📍 ${_count(n, 'place')}';
  static String tripKm(int km) => '🛣️ ${AppStrings.km(km)}';
  static String route(List<String> names) => names.join(' → ');

  // Photos
  static String photosWord(int n) => _word(n, 'photo', 'photos');
  static String perDay(int n) => "That's $n a day 📸";

  // Busiest day
  static const busiestDay = 'Your busiest day 📸';
  static String dayPhotos(int n) => ' ${photosWord(n)}';
  static String dayPlace(String flag, String place) => 'in $flag $place';

  // Photo personality
  static const personalityTitle = 'Your photo personality';
  static const earlyBirdEmoji = '🌄';
  static const earlyBird = 'Early bird';
  static const earlyBirdLine = 'Out with the sunrise, camera ready';
  static const explorerEmoji = '☀️';
  static const explorer = 'Daytime explorer';
  static const explorerLine = 'Out and about all day long';
  static const sunsetChaserEmoji = '🌅';
  static const sunsetChaser = 'Sunset chaser';
  static const sunsetChaserLine = 'Golden hour is your hour';
  static const nightOwlEmoji = '🌙';
  static const nightOwl = 'Night owl';
  static const nightOwlLine = 'The city lights get you every time';
  static String peakHour(int h) => 'Most photos around ${hour(h)}';
  static String hour(int h) =>
      '${h % 12 == 0 ? 12 : h % 12} ${h < 12 ? 'am' : 'pm'}';
  static const chartHours = [0, 6, 12, 18];

  // Favourite spot
  static const fave = 'Your fave spot 💛';
  static const longestStay = 'Your longest stay 🌴';

  // Summary
  static const daysLabel = 'days away';
  static const countriesLabel = 'countries';
  static const citiesLabel = 'cities';
  static const kmLabel = 'km';
  static const photosLabel = 'photos';
  static const flightsLabel = 'flights';
  static String summaryFave(String flag, String name) =>
      '💛 Fave spot: $flag $name';
  static String summaryPersonality(String emoji, String name) =>
      "$emoji You're a $name";

  // Actions and states
  static const share = 'Share my recap 📤';
  static const shareSoon = 'Sharing your recap is coming soon 📤';
  static const back = 'Back to my trips';
  static const close = 'Close recap';
  static const empty =
      'No trips to recap yet. Trips show up once you travel away from home.';
}
