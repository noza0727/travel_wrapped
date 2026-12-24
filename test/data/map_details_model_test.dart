import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:travel_wrapped/data/models/map_details_model.dart';
import 'package:travel_wrapped/domain/entities/map_details.dart';

void main() {
  test('parses compact rows, most important names first', () {
    final model = MapDetailsModel.parse('''
{"countries":[["TH","Thailand",101.0,15.0,3]],
 "cities":[["Bangkok",100.5,13.75,1.7,1,"Бангкок"],["Hua Hin",99.96,12.57,6,0]],
 "waters":[["Gulf of Thailand",102.2,9.0,4,"s"],["Pacific Ocean",-144,36.8,1,"o"],
           ["Lake Toba",98.9,2.6,5,"l"]],
 "rivers":[[3,[100.0,15.0,100.5,14.0]]],
 "lakes":[[2,[[98.0,2.0,99.0,2.0,99.0,3.0,98.0,2.0]]]]}
''');
    expect(model.labels.map((l) => l.name), [
      'Pacific Ocean',
      'Bangkok',
      'Thailand',
      'Gulf of Thailand',
      'Lake Toba',
      'Hua Hin',
    ]);
    final thailand = model.labels.firstWhere((l) => l.name == 'Thailand');
    expect(thailand.kind, MapLabelKind.country);
    expect(thailand.countryCode, 'TH');
    expect(thailand.point.latitude, 15.0);
    expect(model.labels[1].kind, MapLabelKind.capital);
    expect(model.labels[1].nameRu, 'Бангкок');
    expect(model.labels.last.kind, MapLabelKind.city);
    expect(model.labels.last.nameRu, isNull);
    expect(model.rivers.single.points, [100.0, 15.0, 100.5, 14.0]);
    expect(model.lakes.single.rings.single.length, 8);
  });

  test('the bundled file loads and has every layer', () {
    final details = MapDetailsModel.parse(
      File('assets/geo/map_details.json').readAsStringSync(),
    ).toEntity();
    String? code(String name) =>
        details.labels.firstWhere((l) => l.name == name).countryCode;

    expect(code('Thailand'), 'TH');
    expect(
      details.labels.where((l) => l.kind == MapLabelKind.capital),
      isNotEmpty,
    );
    expect(details.labels.map((l) => l.name), contains('Gulf of Thailand'));
    expect(details.rivers, isNotEmpty);
    expect(details.lakes, isNotEmpty);
    for (var i = 1; i < details.labels.length; i++) {
      expect(
        details.labels[i].minZoom,
        greaterThanOrEqualTo(details.labels[i - 1].minZoom),
      );
    }
  });
}
