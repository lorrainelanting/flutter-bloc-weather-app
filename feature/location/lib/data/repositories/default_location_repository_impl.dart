import '../../domain/models/default_location.dart';
import '../../domain/repositories/default_location_repository.dart';
import '../datasources/local/default_location_local_data_source.dart';

class DefaultLocationRepositoryImpl implements DefaultLocationRepository {
  final DefaultLocationLocalDataSource _localDataSource;

  const DefaultLocationRepositoryImpl(this._localDataSource);

  @override
  Future<DefaultLocation?> getDefaultLocation() =>
      _localDataSource.getDefaultLocation();

  @override
  Future<void> setDefaultLocation(DefaultLocation? location) =>
      _localDataSource.setDefaultLocation(location);
}
