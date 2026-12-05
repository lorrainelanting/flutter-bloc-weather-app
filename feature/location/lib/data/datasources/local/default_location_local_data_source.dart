import '../../../domain/models/default_location.dart';

abstract class DefaultLocationLocalDataSource {
  Future<DefaultLocation?> getDefaultLocation();

  Future<void> setDefaultLocation(DefaultLocation? location);
}
