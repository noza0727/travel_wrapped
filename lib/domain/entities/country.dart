import 'package:equatable/equatable.dart';

/// A country identified by its ISO 3166-1 alpha-2 code.
class Country extends Equatable {
  /// Creates a country.
  const Country({required this.code, required this.name});

  /// Two-letter code, e.g. `ID`.
  final String code;

  /// English name, e.g. `Indonesia`. Screens show it translated.
  final String name;

  static const _regionalIndicatorA = 0x1F1E6;
  static const _letterA = 0x41;

  /// Flag emoji built from [code], e.g. 🇮🇩.
  String get flag => String.fromCharCodes(
    code.toUpperCase().codeUnits.map((c) => _regionalIndicatorA + c - _letterA),
  );

  @override
  List<Object?> get props => [code, name];
}
