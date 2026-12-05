import '../models/temperature_unit.dart';
import '../repositories/temperature_unit_repository.dart';

class SetTemperatureUnitUseCase {
  final TemperatureUnitRepository _repository;

  const SetTemperatureUnitUseCase(this._repository);

  Future<void> execute(TemperatureUnit unit) =>
      _repository.setTemperatureUnit(unit);
}
