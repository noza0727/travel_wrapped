import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:travel_wrapped/core/errors/exceptions.dart';
import 'package:travel_wrapped/data/models/story_edits_model.dart';
import 'package:travel_wrapped/data/models/trip_preferences_model.dart';

/// Reads and writes small user settings on the device.
abstract class PreferencesDataSource {
  /// Saved trip preferences, or `null` if none yet.
  /// Throws [CacheException] if stored data can't be read.
  Future<TripPreferencesModel?> readTripPreferences();

  /// Saves trip preferences. Throws [CacheException] on failure.
  Future<void> writeTripPreferences(TripPreferencesModel model);

  /// Saved cover and story choices by country code (empty if none).
  /// Throws [CacheException] if stored data can't be read.
  Future<Map<String, StoryEditsModel>> readStoryEdits();

  /// Saves cover and story choices. Throws [CacheException] on failure.
  Future<void> writeStoryEdits(Map<String, StoryEditsModel> edits);
}

/// [PreferencesDataSource] backed by `shared_preferences`.
class SharedPreferencesDataSource implements PreferencesDataSource {
  SharedPreferencesDataSource(this._prefs);

  final SharedPreferencesAsync _prefs;

  static const _tripPreferencesKey = 'trip_preferences_v1';
  static const _storyEditsKey = 'story_edits_v1';

  @override
  Future<TripPreferencesModel?> readTripPreferences() async {
    try {
      final json = await _prefs.getString(_tripPreferencesKey);
      if (json == null) return null;
      return TripPreferencesModel.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      );
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> writeTripPreferences(TripPreferencesModel model) async {
    try {
      await _prefs.setString(_tripPreferencesKey, jsonEncode(model.toJson()));
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<Map<String, StoryEditsModel>> readStoryEdits() async {
    try {
      final json = await _prefs.getString(_storyEditsKey);
      if (json == null) return {};
      return (jsonDecode(json) as Map<String, dynamic>).map(
        (code, m) =>
            MapEntry(code, StoryEditsModel.fromJson(m as Map<String, dynamic>)),
      );
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }

  @override
  Future<void> writeStoryEdits(Map<String, StoryEditsModel> edits) async {
    try {
      await _prefs.setString(
        _storyEditsKey,
        jsonEncode(edits.map((code, m) => MapEntry(code, m.toJson()))),
      );
    } on Object catch (e) {
      throw CacheException(e.toString());
    }
  }
}
