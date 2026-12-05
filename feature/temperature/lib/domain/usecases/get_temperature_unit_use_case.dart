import '../models/temperature_unit.dart';
import '../repositories/temperature_unit_repository.dart';

class GetTemperatureUnitUseCase {
  final TemperatureUnitRepository _repository;

  const GetTemperatureUnitUseCase(this._repository);

  Future<TemperatureUnit> execute() => _repository.getTemperatureUnit();
}
