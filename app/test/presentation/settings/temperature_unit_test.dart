import 'package:flutter_test/flutter_test.dart';
import 'package:generic_app/presentation/settings/bloc/default_location_bloc.dart';
import 'package:location/location.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:temperature/temperature.dart';
import 'package:generic_app/presentation/settings/bloc/temperature_unit_bloc.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('TemperatureUnit', () {
    test('formats Celsius and converts Celsius to Fahrenheit', () {
      expect(TemperatureUnit.celsius.format(20.4), '20°C');
      expect(TemperatureUnit.fahrenheit.format(0), '32°F');
    });
  });

  group('TemperatureUnitBloc', () {
    test('defaults to Celsius when no unit is persisted', () async {
      SharedPreferences.setMockInitialValues({});
      final bloc = _createTemperatureUnitBloc();

      final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
      bloc.add(const TemperatureUnitLoadRequested());
      await loaded;

      expect(bloc.state.unit, TemperatureUnit.celsius);
      expect(bloc.state.isLoading, isFalse);
      await bloc.close();
    });

    test('loads the persisted temperature unit', () async {
      SharedPreferences.setMockInitialValues({
        'weather_temperature_unit': 'fahrenheit',
      });
      final bloc = _createTemperatureUnitBloc();

      final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
      bloc.add(const TemperatureUnitLoadRequested());
      await loaded;

      expect(bloc.state.unit, TemperatureUnit.fahrenheit);
      expect(bloc.state.isLoading, isFalse);
      await bloc.close();
    });

    test('persists a selected temperature unit', () async {
      SharedPreferences.setMockInitialValues({});
      final bloc = _createTemperatureUnitBloc();
      final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
      bloc.add(const TemperatureUnitLoadRequested());
      await loaded;

      final updated = bloc.stream.firstWhere(
        (state) => state.unit == TemperatureUnit.fahrenheit,
      );
      bloc.add(const TemperatureUnitSetRequested(TemperatureUnit.fahrenheit));
      await updated;

      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('weather_temperature_unit'), 'fahrenheit');
      expect(bloc.state.unit, TemperatureUnit.fahrenheit);
      await bloc.close();
    });
  });

  group('DefaultLocationBloc', () {
    const location = DefaultLocation(
      name: 'London',
      country: 'GB',
      state: 'England',
      latitude: 51.5072,
      longitude: -0.1276,
    );

    test('uses device location when no default is stored', () async {
      SharedPreferences.setMockInitialValues({});
      final bloc = _createDefaultLocationBloc();

      final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
      bloc.add(const DefaultLocationLoadRequested());
      await loaded;

      expect(bloc.state.location, isNull);
      expect(bloc.state.isLoading, isFalse);
      await bloc.close();
    });

    test('persists and clears the selected default location', () async {
      SharedPreferences.setMockInitialValues({});
      final bloc = _createDefaultLocationBloc();

      final loaded = bloc.stream.firstWhere((state) => !state.isLoading);
      bloc.add(const DefaultLocationLoadRequested());
      await loaded;

      final saved = bloc.stream.firstWhere((state) => !state.isSaving);
      bloc.add(const DefaultLocationSetRequested(location));
      await saved;

      final reloadBloc = _createDefaultLocationBloc();
      final reloaded = reloadBloc.stream.firstWhere(
        (state) => !state.isLoading,
      );
      reloadBloc.add(const DefaultLocationLoadRequested());
      await reloaded;
      expect(reloadBloc.state.location, location);

      final cleared = bloc.stream.firstWhere((state) => !state.isSaving);
      bloc.add(const DefaultLocationSetRequested(null));
      await cleared;
      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('default_weather_location'), isNull);
      expect(bloc.state.location, isNull);
      await bloc.close();
      await reloadBloc.close();
    });
  });
}

TemperatureUnitBloc _createTemperatureUnitBloc() {
  final localDataSource = SharedPreferencesTemperatureUnitDataSource();
  final repository = TemperatureUnitRepositoryImpl(localDataSource);
  return TemperatureUnitBloc(
    GetTemperatureUnitUseCase(repository),
    SetTemperatureUnitUseCase(repository),
  );
}

DefaultLocationBloc _createDefaultLocationBloc() {
  final localDataSource = SharedPreferencesDefaultLocationDataSource();
  final repository = DefaultLocationRepositoryImpl(localDataSource);
  return DefaultLocationBloc(
    GetDefaultLocationUseCase(repository),
    SetDefaultLocationUseCase(repository),
  );
}
