import '../../domain/models/temperature_unit.dart';
import '../../domain/repositories/temperature_unit_repository.dart';
import '../datasources/local/temperature_unit_local_data_source.dart';

class TemperatureUnitRepositoryImpl implements TemperatureUnitRepository {
  final TemperatureUnitLocalDataSource _localDataSource;

  const TemperatureUnitRepositoryImpl(this._localDataSource);

  @override
  Future<TemperatureUnit> getTemperatureUnit() async =>
      await _localDataSource.getTemperatureUnit() ?? TemperatureUnit.celsius;

  @override
  Future<void> setTemperatureUnit(TemperatureUnit unit) =>
      _localDataSource.setTemperatureUnit(unit);
}
