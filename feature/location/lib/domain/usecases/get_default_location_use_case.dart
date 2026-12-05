import '../models/default_location.dart';
import '../repositories/default_location_repository.dart';

class GetDefaultLocationUseCase {
  final DefaultLocationRepository _repository;

  const GetDefaultLocationUseCase(this._repository);

  Future<DefaultLocation?> execute() => _repository.getDefaultLocation();
}
