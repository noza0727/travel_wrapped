import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/country.dart';

part 'country_model.freezed.dart';
part 'country_model.g.dart';

/// Country metadata from the bundled borders file (`assets/geo/countries.json`).
@freezed
abstract class CountryModel with _$CountryModel {
  const factory CountryModel({
    @JsonKey(name: 'c') required String code,
    @JsonKey(name: 'n') required String name,
  }) = _CountryModel;

  factory CountryModel.fromJson(Map<String, dynamic> json) =>
      _$CountryModelFromJson(json);
}

/// Converts a [CountryModel] into a domain [Country].
extension CountryModelMapper on CountryModel {
  Country toEntity() => Country(code: code, name: name);
}
