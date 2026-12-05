import '../../../domain/models/temperature_unit.dart';

abstract class TemperatureUnitLocalDataSource {
  Future<TemperatureUnit?> getTemperatureUnit();

  Future<void> setTemperatureUnit(TemperatureUnit unit);
}
