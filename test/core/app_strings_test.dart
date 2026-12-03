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
}
