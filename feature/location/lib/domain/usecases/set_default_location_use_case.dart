import '../models/default_location.dart';
import '../repositories/default_location_repository.dart';

class SetDefaultLocationUseCase {
  final DefaultLocationRepository _repository;

  const SetDefaultLocationUseCase(this._repository);

  Future<void> execute(DefaultLocation? location) =>
      _repository.setDefaultLocation(location);
}
