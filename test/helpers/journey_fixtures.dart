import 'package:travel_wrapped/domain/entities/country.dart';
import 'package:travel_wrapped/domain/entities/geo_point.dart';
import 'package:travel_wrapped/domain/entities/home_area.dart';
import 'package:travel_wrapped/domain/entities/library_scan.dart';
import 'package:travel_wrapped/domain/entities/located_photo.dart';

/// A named place with its country, for building test photos.
typedef Place = ({GeoPoint at, Country country});

const uz = Country(code: 'UZ', name: 'Uzbekistan');
const th = Country(code: 'TH', name: 'Thailand');
const my = Country(code: 'MY', name: 'Malaysia');
const id = Country(code: 'ID', name: 'Indonesia');
const kr = Country(code: 'KR', name: 'South Korea');
const kg = Country(code: 'KG', name: 'Kyrgyzstan');
const ru = Country(code: 'RU', name: 'Russia');
const ge = Country(code: 'GE', name: 'Georgia');
const am = Country(code: 'AM', name: 'Armenia');

const Place tashkent = (at: GeoPoint(41.31, 69.28), country: uz);
const Place samarkand = (at: GeoPoint(39.65, 66.96), country: uz);
const Place bukhara = (at: GeoPoint(39.77, 64.42), country: uz);
const Place bangkok = (at: GeoPoint(13.75, 100.50), country: th);
const Place bangkokAirport = (at: GeoPoint(13.69, 100.75), country: th);
const Place krabi = (at: GeoPoint(8.09, 98.91), country: th);
const Place penang = (at: GeoPoint(5.41, 100.33), country: my);
const Place kualaLumpur = (at: GeoPoint(3.14, 101.69), country: my);
const Place ubud = (at: GeoPoint(-8.507, 115.263), country: id);
const Place canggu = (at: GeoPoint(-8.648, 115.139), country: id);
const Place seoul = (at: GeoPoint(37.57, 126.98), country: kr);
const Place issykKul = (at: GeoPoint(42.65, 77.08), country: kg);
const Place moscow = (at: GeoPoint(55.75, 37.62), country: ru);
const Place tbilisi = (at: GeoPoint(41.72, 44.79), country: ge);
const Place yerevan = (at: GeoPoint(40.18, 44.51), country: am);

/// Neighbourhoods across Bangkok, ~20 km from end to end.
const List<Place> bangkokAreas = [
  (at: GeoPoint(13.725, 100.53), country: th), // Silom
  (at: GeoPoint(13.80, 100.55), country: th), // Chatuchak
  (at: GeoPoint(13.668, 100.605), country: th), // Bang Na
  (at: GeoPoint(13.72, 100.47), country: th), // Thonburi
  (at: GeoPoint(13.83, 100.56), country: th), // Lat Phrao
];

/// Home in Tashkent, as the scan would report it.
const home = HomeArea(
  center: GeoPoint(41.31, 69.28),
  country: uz,
  photoCount: 0,
  coverPhotoId: null,
);

var _next = 0;

/// One photo at [place], taken at [t].
LocatedPhoto shot(Place place, DateTime t) => LocatedPhoto(
  id: 'p${_next++}',
  takenAt: t,
  location: place.at,
  country: place.country,
);

/// [perDay] photos a day at [place] for [days] days from [start], every
/// [everyDays] days, between 10:00 and noon.
List<LocatedPhoto> stay(
  Place place,
  DateTime start,
  int days, {
  int perDay = 3,
  int everyDays = 1,
}) => [
  for (var d = 0; d < days; d++)
    for (var i = 0; i < perDay; i++)
      shot(
        place,
        DateTime(start.year, start.month, start.day + d * everyDays, 10 + i),
      ),
];

/// A finished scan of [photos] (stored newest first) with [home].
LibraryScan finishedScan(List<LocatedPhoto> photos) => LibraryScan(
  scanned: photos.length,
  total: photos.length,
  photos: photos.reversed.toList(),
  home: home,
  visits: const [],
  photosWithoutLocation: 0,
  isComplete: true,
);
