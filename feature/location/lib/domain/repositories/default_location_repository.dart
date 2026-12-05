import '../models/default_location.dart';

abstract class DefaultLocationRepository {
  Future<DefaultLocation?> getDefaultLocation();

  Future<void> setDefaultLocation(DefaultLocation? location);
}
