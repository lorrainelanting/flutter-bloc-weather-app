import 'dart:convert';

import 'package:core/core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/models/default_location.dart';
import 'default_location_local_data_source.dart';

class SharedPreferencesDefaultLocationDataSource
    implements DefaultLocationLocalDataSource {
  static const _storageKey = 'default_weather_location';

  Future<SharedPreferences> get _preferences => SharedPreferences.getInstance();

  @override
  Future<DefaultLocation?> getDefaultLocation() async {
    final value = (await _preferences).getString(_storageKey);
    if (value == null) return null;

    try {
      final decoded = jsonDecode(value);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Default location data is invalid');
      }

      final name = decoded['name'];
      final country = decoded['country'];
      final state = decoded['state'];
      final latitude = decoded['latitude'];
      final longitude = decoded['longitude'];
      if (name is! String ||
          country is! String ||
          (state != null && state is! String) ||
          latitude is! num ||
          longitude is! num) {
        throw const FormatException('Default location data is invalid');
      }

      return DefaultLocation(
        name: name,
        country: country,
        state: state,
        latitude: latitude.toDouble(),
        longitude: longitude.toDouble(),
      );
    } on FormatException catch (error) {
      throw CacheFailure('INVALID_DEFAULT_LOCATION', error.message);
    } on TypeError catch (error) {
      throw CacheFailure('INVALID_DEFAULT_LOCATION', error.toString());
    }
  }

  @override
  Future<void> setDefaultLocation(DefaultLocation? location) async {
    final preferences = await _preferences;
    if (location == null) {
      final removed = await preferences.remove(_storageKey);
      if (!removed) {
        throw const CacheFailure(
          'DEFAULT_LOCATION_REMOVE_FAILED',
          'Could not clear your default location',
        );
      }
      return;
    }

    final saved = await preferences.setString(
      _storageKey,
      jsonEncode({
        'name': location.name,
        'country': location.country,
        'state': location.state,
        'latitude': location.latitude,
        'longitude': location.longitude,
      }),
    );
    if (!saved) {
      throw const CacheFailure(
        'DEFAULT_LOCATION_WRITE_FAILED',
        'Could not save your default location',
      );
    }
  }
}
