import 'package:shared_preferences/shared_preferences.dart';

import '../../../domain/models/temperature_unit.dart';
import 'temperature_unit_local_data_source.dart';

class SharedPreferencesTemperatureUnitDataSource
    implements TemperatureUnitLocalDataSource {
  static const _preferenceKey = 'weather_temperature_unit';

  Future<SharedPreferences> get _preferences => SharedPreferences.getInstance();

  @override
  Future<TemperatureUnit?> getTemperatureUnit() async {
    final savedUnit = (await _preferences).getString(_preferenceKey);
    return switch (savedUnit) {
      null => null,
      'celsius' => TemperatureUnit.celsius,
      'fahrenheit' => TemperatureUnit.fahrenheit,
      _ => throw FormatException(
        'Unknown temperature unit preference: $savedUnit',
      ),
    };
  }

  @override
  Future<void> setTemperatureUnit(TemperatureUnit unit) async {
    final saved = await (await _preferences).setString(
      _preferenceKey,
      unit.name,
    );
    if (!saved) {
      throw StateError('Failed to save temperature unit preference');
    }
  }
}
