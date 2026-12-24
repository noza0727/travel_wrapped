import 'package:intl/intl.dart';
import 'package:travel_wrapped/core/l10n/app_localizations.dart';

/// Dates, numbers and info lines built from the translated texts. Word
/// order lives in the ARB files; month and weekday names come from `intl`.
extension L10nFormats on AppLocalizations {
  /// "14,210" / "14 210".
  String number(int n) => NumberFormat.decimalPattern(localeName).format(n);

  /// "Mar 1" / "1 мар.".
  String day(DateTime d) => dayOfMonth(_month(d), d.day);

  /// "Wed, Mar 12" / "ср, 12 мар.".
  String dayWithWeekday(DateTime d) =>
      weekdayDate(DateFormat.E(localeName).format(d), day(d));

  /// "Mar 2025" / "март 2025".
  String monthOf(DateTime d) =>
      monthYear(DateFormat('LLL', localeName).format(d), d.year);

  /// "Mar 1 – 7, 2026", "Feb 27 – Mar 3, 2026" or
  /// "Dec 28, 2025 – Jan 3, 2026"; a single day is "Mar 1, 2026".
  String dateRange(DateTime from, DateTime to) {
    if (from.year != to.year) {
      return dateSpan(
        dateWithYear(day(from), from.year),
        dateWithYear(day(to), to.year),
      );
    }
    if (from.month != to.month) {
      return dateWithYear(dateSpan(day(from), day(to)), to.year);
    }
    if (from.day != to.day) {
      final days = daysInMonth(_month(to), from.day, to.day);
      return dateWithYear(days, to.year);
    }
    return dateWithYear(day(to), to.year);
  }

  /// "Mar 1", "Mar 1–4" or "Feb 27 – Mar 3".
  String shortDateRange(DateTime from, DateTime to) {
    if (from.month != to.month || from.year != to.year) {
      return dateSpan(day(from), day(to));
    }
    return from.day == to.day
        ? day(from)
        : daysInMonthShort(_month(to), from.day, to.day);
  }

  /// "🇺🇿 Uzbekistan · 1,234 photos".
  String homeMeta(String flag, String country, int photoCount) =>
      _line(['$flag $country', photos(photoCount)]);

  /// "6 days · 402 photos", plus "away from home" for [domestic] trips.
  String visitMeta(int dayCount, int photoCount, {bool domestic = false}) =>
      _line([days(dayCount), photos(photoCount), if (domestic) awayFromHome]);

  /// "12 countries · 26 places".
  String mapSummary(int countryCount, int placeCount) =>
      _line([countries(countryCount), places(placeCount)]);

  /// "Mar 2025 · 6 places".
  String tripMeta(DateTime start, int placeCount) =>
      _line([monthOf(start), places(placeCount)]);

  /// "Thailand · Mar 2025".
  String tripPill(String title, DateTime start) =>
      _line([title, monthOf(start)]);

  /// "Mar 1 – 20, 2025 · 20 days".
  String tripDates(DateTime from, DateTime to, int dayCount) =>
      _line([dateRange(from, to), days(dayCount)]);

  /// "Mar 1–4 · 12 photos", under a place's name in its gallery.
  String galleryMeta(DateTime from, DateTime to, int photoCount) =>
      _line([shortDateRange(from, to), photos(photoCount)]);

  /// Short month name as it stands beside a day: "May" / "мая".
  /// `DateFormat.MMM` would give the form without a day: "май".
  String _month(DateTime d) =>
      DateFormat(null, localeName).dateSymbols.SHORTMONTHS[d.month - 1];

  static String _line(List<String> parts) => parts.join(' · ');
}
