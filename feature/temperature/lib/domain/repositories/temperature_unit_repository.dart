import '../models/temperature_unit.dart';

abstract class TemperatureUnitRepository {
  Future<TemperatureUnit> getTemperatureUnit();

  Future<void> setTemperatureUnit(TemperatureUnit unit);
}
