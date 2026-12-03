import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/core/constants/app_assets.dart';
import 'package:travel_wrapped/data/datasources/country_shapes.dart';

void main() {
  late CountryShapes shapes;

  setUpAll(() {
    shapes = CountryShapes.parse(
      File(AppAssets.countryBorders).readAsStringSync(),
    );
  });

  String? codeAt(double lat, double lon) => shapes.locate(lat, lon)?.code;

  test('cities inland resolve to their country', () {
    expect(codeAt(13.75, 100.50), 'TH'); // Bangkok
    expect(codeAt(3.14, 101.69), 'MY'); // Kuala Lumpur
    expect(codeAt(-8.51, 115.26), 'ID'); // Ubud, Bali
    expect(codeAt(48.86, 2.35), 'FR'); // Paris (coded -99 in raw data)
    expect(codeAt(59.91, 10.75), 'NO'); // Oslo (coded -99 in raw data)
  });

  test('small islands and beaches resolve', () {
    expect(codeAt(-8.73, 115.54), 'ID'); // Nusa Penida
    expect(codeAt(7.74, 98.77), 'TH'); // Phi Phi islands
    expect(codeAt(5.41, 100.33), 'MY'); // Penang
    expect(codeAt(10.09, 99.84), 'TH'); // Koh Tao
    expect(codeAt(6.49, 99.30), 'TH'); // Koh Lipe (Malaysia is 0.35° away)
    expect(codeAt(-8.35, 116.04), 'ID'); // Gili Trawangan
  });

  test('a boat just off the coast snaps to the nearest country', () {
    expect(codeAt(-8.85, 115.10), 'ID'); // sea south of Bali
  });

  test('open ocean has no country', () {
    expect(codeAt(0, -140), isNull); // middle of the Pacific
  });

  test('neighbours across a border are told apart', () {
    expect(codeAt(1.35, 103.82), 'SG'); // Singapore
    expect(codeAt(1.49, 103.74), 'MY'); // Johor Bahru
  });
}
