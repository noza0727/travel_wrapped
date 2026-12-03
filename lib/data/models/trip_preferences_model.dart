import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:travel_wrapped/domain/entities/trip_preferences.dart';

part 'trip_preferences_model.freezed.dart';
part 'trip_preferences_model.g.dart';

/// Stored form of [TripPreferences].
@freezed
abstract class TripPreferencesModel with _$TripPreferencesModel {
  const factory TripPreferencesModel({
    @Default(false) bool includeHome,
    @Default(<String, bool>{}) Map<String, bool> countryChoices,
  }) = _TripPreferencesModel;

  factory TripPreferencesModel.fromJson(Map<String, dynamic> json) =>
      _$TripPreferencesModelFromJson(json);

  /// Builds the stored form of [entity].
  factory TripPreferencesModel.fromEntity(TripPreferences entity) =>
      TripPreferencesModel(
        includeHome: entity.includeHome,
        countryChoices: entity.countryChoices,
      );
}

/// Converts a [TripPreferencesModel] into domain [TripPreferences].
extension TripPreferencesModelMapper on TripPreferencesModel {
  TripPreferences toEntity() =>
      TripPreferences(includeHome: includeHome, countryChoices: countryChoices);
}
