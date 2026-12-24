import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:travel_wrapped/core/l10n/l10n_formats.dart';

import '../helpers/l10n.dart';

void main() {
  setUpAll(initializeDateFormatting);

  test('counts are pluralised and grouped', () {
    expect(en.visitMeta(1, 1), '1 day · 1 photo');
    expect(en.visitMeta(6, 14210), '6 days · 14,210 photos');
    expect(
      en.visitMeta(2, 54, domestic: true),
      '2 days · 54 photos · away from home',
    );
    expect(
      en.homeMeta('🇺🇿', 'Uzbekistan', 1234567),
      '🇺🇿 Uzbekistan · 1,234,567 photos',
    );
  });

  test('home title and trip pills', () {
    expect(en.homeTitle(1), "You've been to 1 country 🌍");
    expect(en.homeTitle(3), "You've been to 3 countries 🌍");
    expect(en.days(1), '1 day');
    expect(en.photos(402), '402 photos');
  });

  test('date ranges collapse shared month and year', () {
    expect(
      en.dateRange(DateTime(2026, 3), DateTime(2026, 3, 1, 20)),
      'Mar 1, 2026',
    );
    expect(
      en.dateRange(DateTime(2026, 3), DateTime(2026, 3, 7)),
      'Mar 1 – 7, 2026',
    );
    expect(
      en.dateRange(DateTime(2026, 2, 27), DateTime(2026, 3, 3)),
      'Feb 27 – Mar 3, 2026',
    );
    expect(
      en.dateRange(DateTime(2025, 12, 28), DateTime(2026, 1, 3)),
      'Dec 28, 2025 – Jan 3, 2026',
    );
  });

  test('trip in focus: pill, dates and short ranges', () {
    expect(
      en.tripPill('Thailand', DateTime(2025, 3, 4)),
      'Thailand · Mar 2025',
    );
    expect(
      en.tripDates(DateTime(2025, 3), DateTime(2025, 3, 20), 20),
      'Mar 1 – 20, 2025 · 20 days',
    );
    expect(
      en.shortDateRange(DateTime(2025, 3), DateTime(2025, 3, 1, 9)),
      'Mar 1',
    );
    expect(
      en.shortDateRange(DateTime(2025, 3), DateTime(2025, 3, 4)),
      'Mar 1–4',
    );
    expect(
      en.shortDateRange(DateTime(2025, 2, 27), DateTime(2025, 3, 3)),
      'Feb 27 – Mar 3',
    );
    expect(
      en.galleryMeta(DateTime(2025, 3), DateTime(2025, 3, 4), 12),
      'Mar 1–4 · 12 photos',
    );
    expect(en.countriesLabel(1), 'country');
    expect(en.placesLabel(6), 'places');
  });

  test('Russian counts use the right word forms', () {
    expect(
      [
        for (final n in [1, 2, 5, 11, 21, 104]) ru.days(n),
      ],
      ['1 день', '2 дня', '5 дней', '11 дней', '21 день', '104 дня'],
    );
    expect(ru.places(3), '3 места');
    expect(ru.countries(12), '12 стран');
    expect(ru.countriesLabel(22), 'страны');
    expect(ru.homeTitle(1), 'Вы побывали в 1 стране 🌍');
    expect(ru.homeTitle(3), 'Вы побывали в 3 странах 🌍');
    // Thousands are split by a non-breaking space.
    expect(ru.visitMeta(6, 14210), '6 дней · 14\u00A0210 фото');
  });

  test('Russian dates put the day before the month', () {
    expect(ru.day(DateTime(2026, 5, 9)), '9 мая');
    expect(ru.dayWithWeekday(DateTime(2025, 3, 12)), 'ср, 12 мар.');
    expect(ru.monthOf(DateTime(2025, 3)), 'март 2025');
    expect(
      ru.dateRange(DateTime(2026, 3), DateTime(2026, 3, 7)),
      '1 – 7 мар. 2026',
    );
    expect(
      ru.dateRange(DateTime(2026, 2, 27), DateTime(2026, 3, 3)),
      '27 февр. – 3 мар. 2026',
    );
    expect(
      ru.dateRange(DateTime(2025, 12, 28), DateTime(2026, 1, 3)),
      '28 дек. 2025 – 3 янв. 2026',
    );
    expect(
      ru.shortDateRange(DateTime(2025, 3), DateTime(2025, 3, 4)),
      '1–4 мар.',
    );
  });
}
