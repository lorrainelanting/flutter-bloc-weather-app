import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:location/data/datasources/local/shared_preferences_default_location_data_source.dart';
import 'package:location/domain/models/default_location.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists and restores the default location', () async {
    const location = DefaultLocation(
      name: 'London',
      country: 'GB',
      state: 'England',
      latitude: 51.5072,
      longitude: -0.1276,
    );
    final dataSource = SharedPreferencesDefaultLocationDataSource();

    await dataSource.setDefaultLocation(location);

    expect(await dataSource.getDefaultLocation(), location);
  });

  test('clears the default location', () async {
    final dataSource = SharedPreferencesDefaultLocationDataSource();
    await dataSource.setDefaultLocation(
      const DefaultLocation(
        name: 'London',
        country: 'GB',
        latitude: 51.5072,
        longitude: -0.1276,
      ),
    );

    await dataSource.setDefaultLocation(null);

    expect(await dataSource.getDefaultLocation(), isNull);
  });

  test('rejects invalid stored data', () async {
    await SharedPreferences.getInstance().then(
      (preferences) => preferences.setString('default_weather_location', '{}'),
    );
    final dataSource = SharedPreferencesDefaultLocationDataSource();

    await expectLater(
      dataSource.getDefaultLocation(),
      throwsA(isA<CacheFailure>()),
    );
  });
}
