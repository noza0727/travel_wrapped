import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_strings.dart';

void main() {
  test('counts are pluralised and grouped', () {
    expect(AppStrings.visitMeta(1, 1), '1 day · 1 photo');
    expect(AppStrings.visitMeta(6, 14210), '6 days · 14,210 photos');
    expect(
      AppStrings.visitMeta(2, 54, domestic: true),
      '2 days · 54 photos · away from home',
    );
    expect(
      AppStrings.homeMeta('🇺🇿', 'Uzbekistan', 1234567),
      '🇺🇿 Uzbekistan · 1,234,567 photos',
    );
  });

  test('home title and trip pills', () {
    expect(AppStrings.homeTitle(1), "You've been to 1 country 🌍");
    expect(AppStrings.homeTitle(3), "You've been to 3 countries 🌍");
    expect(AppStrings.tripDays(1), '☀️ 1 day');
    expect(AppStrings.tripPhotos(402), '📸 402 photos');
  });

  test('date ranges collapse shared month and year', () {
    expect(
      AppStrings.dateRange(DateTime(2026, 3), DateTime(2026, 3, 1, 20)),
      'Mar 1, 2026',
    );
    expect(
      AppStrings.dateRange(DateTime(2026, 3), DateTime(2026, 3, 7)),
      'Mar 1 – 7, 2026',
    );
    expect(
      AppStrings.dateRange(DateTime(2026, 2, 27), DateTime(2026, 3, 3)),
      'Feb 27 – Mar 3, 2026',
    );
    expect(
      AppStrings.dateRange(DateTime(2025, 12, 28), DateTime(2026, 1, 3)),
      'Dec 28, 2025 – Jan 3, 2026',
    );
  });

  test('trip in focus: pill, dates and short ranges', () {
    expect(
      AppStrings.tripPill('Thailand', DateTime(2025, 3, 4)),
      'Thailand · Mar 2025',
    );
    expect(
      AppStrings.tripDates(DateTime(2025, 3), DateTime(2025, 3, 20), 20),
      'Mar 1 – 20, 2025 · 20 days',
    );
    expect(
      AppStrings.shortDateRange(DateTime(2025, 3), DateTime(2025, 3, 1, 9)),
      'Mar 1',
    );
    expect(
      AppStrings.shortDateRange(DateTime(2025, 3), DateTime(2025, 3, 4)),
      'Mar 1–4',
    );
    expect(
      AppStrings.shortDateRange(DateTime(2025, 2, 27), DateTime(2025, 3, 3)),
      'Feb 27 – Mar 3',
    );
    expect(
      AppStrings.galleryMeta(DateTime(2025, 3), DateTime(2025, 3, 4), 12),
      'Mar 1–4 · 12 photos',
    );
    expect(AppStrings.countriesLabel(1), 'country');
    expect(AppStrings.placesLabel(6), 'places');
  });
}
