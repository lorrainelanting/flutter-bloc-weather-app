// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:auth/auth.dart' as _i662;
import 'package:core/core.dart' as _i494;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:generic_app/injection/injection.dart' as _i461;
import 'package:generic_app/navigation/navigation_service_impl.dart' as _i1067;
import 'package:generic_app/presentation/auth/login/bloc/login_bloc.dart'
    as _i424;
import 'package:generic_app/presentation/auth/register/bloc/register_bloc.dart'
    as _i806;
import 'package:generic_app/presentation/home/bloc/home_bloc.dart' as _i55;
import 'package:generic_app/presentation/saved_cities/bloc/saved_cities_bloc.dart'
    as _i64;
import 'package:generic_app/presentation/settings/bloc/default_location_bloc.dart'
    as _i137;
import 'package:generic_app/presentation/settings/bloc/temperature_unit_bloc.dart'
    as _i991;
import 'package:get_it/get_it.dart' as _i174;
import 'package:google_sign_in/google_sign_in.dart' as _i116;
import 'package:injectable/injectable.dart' as _i526;
import 'package:location/location.dart' as _i645;
import 'package:temperature/temperature.dart' as _i943;
import 'package:weather/domain/usecases/get_weather_by_location_usecase.dart'
    as _i584;
import 'package:weather/domain/usecases/get_weather_for_saved_location_usecase.dart'
    as _i337;
import 'package:weather/domain/usecases/get_weather_usecase.dart' as _i9;
import 'package:weather/weather.dart' as _i217;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i116.GoogleSignIn>(() => registerModule.googleSignIn);
    gh.lazySingleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i494.AppConfig>(() => registerModule.appConfig);
    gh.lazySingleton<_i494.LocationService>(
      () => registerModule.locationService,
    );
    gh.lazySingleton<_i662.AuthLocalDataSource>(
      () => registerModule.authLocalDataSource,
    );
    gh.lazySingleton<_i217.SavedCitiesLocalDataSource>(
      () => registerModule.savedCitiesLocalDataSource,
    );
    gh.lazySingleton<_i645.DefaultLocationLocalDataSource>(
      () => registerModule.defaultLocationLocalDataSource,
    );
    gh.lazySingleton<_i943.TemperatureUnitLocalDataSource>(
      () => registerModule.temperatureUnitLocalDataSource,
    );
    gh.lazySingleton<_i645.DefaultLocationRepository>(
      () => registerModule.getDefaultLocationRepository(
        gh<_i645.DefaultLocationLocalDataSource>(),
      ),
    );
    gh.factory<_i645.GetDefaultLocationUseCase>(
      () => registerModule.getGetDefaultLocationUseCase(
        gh<_i645.DefaultLocationRepository>(),
      ),
    );
    gh.factory<_i645.SetDefaultLocationUseCase>(
      () => registerModule.getSetDefaultLocationUseCase(
        gh<_i645.DefaultLocationRepository>(),
      ),
    );
    gh.lazySingleton<_i494.BaseApiClient>(
      () => registerModule.getBaseApiClient(gh<_i494.AppConfig>()),
    );
    gh.lazySingleton<_i494.NavigationService>(
      () => _i1067.NavigationServiceImpl(),
    );
    gh.factory<_i217.OpenWeatherApiService>(
      () => registerModule.getOpenWeatherApiService(gh<_i494.BaseApiClient>()),
    );
    gh.lazySingleton<_i662.AuthRemoteDataSource>(
      () => registerModule.getAuthRemoteDataSource(
        gh<_i116.GoogleSignIn>(),
        gh<_i59.FirebaseAuth>(),
      ),
    );
    gh.lazySingleton<_i662.AuthRepository>(
      () => registerModule.getAuthRepository(
        gh<_i662.AuthLocalDataSource>(),
        gh<_i662.AuthRemoteDataSource>(),
      ),
    );
    gh.lazySingleton<_i943.TemperatureUnitRepository>(
      () => registerModule.getTemperatureUnitRepository(
        gh<_i943.TemperatureUnitLocalDataSource>(),
      ),
    );
    gh.factory<_i943.GetTemperatureUnitUseCase>(
      () => registerModule.getGetTemperatureUnitUseCase(
        gh<_i943.TemperatureUnitRepository>(),
      ),
    );
    gh.factory<_i943.SetTemperatureUnitUseCase>(
      () => registerModule.getSetTemperatureUnitUseCase(
        gh<_i943.TemperatureUnitRepository>(),
      ),
    );
    gh.factory<_i991.TemperatureUnitBloc>(
      () => _i991.TemperatureUnitBloc(
        gh<_i943.GetTemperatureUnitUseCase>(),
        gh<_i943.SetTemperatureUnitUseCase>(),
      ),
    );
    gh.factory<_i137.DefaultLocationBloc>(
      () => _i137.DefaultLocationBloc(
        gh<_i645.GetDefaultLocationUseCase>(),
        gh<_i645.SetDefaultLocationUseCase>(),
      ),
    );
    gh.lazySingleton<_i217.WeatherRepository>(
      () => registerModule.getWeatherRepository(
        gh<_i217.OpenWeatherApiService>(),
        gh<_i494.AppConfig>(),
        gh<_i217.SavedCitiesLocalDataSource>(),
      ),
    );
    gh.factory<_i662.LoginWithEmailUseCase>(
      () => registerModule.getLoginWithEmailUseCase(gh<_i662.AuthRepository>()),
    );
    gh.factory<_i662.LoginWithGoogleUseCase>(
      () =>
          registerModule.getLoginWithGoogleUseCase(gh<_i662.AuthRepository>()),
    );
    gh.factory<_i662.RegisterWithEmailUseCase>(
      () => registerModule.getRegisterWithEmailUseCase(
        gh<_i662.AuthRepository>(),
      ),
    );
    gh.factory<_i662.RegisterWithGoogleUseCase>(
      () => registerModule.getRegisterWithGoogleUseCase(
        gh<_i662.AuthRepository>(),
      ),
    );
    gh.factory<_i662.SignOutUseCase>(
      () => registerModule.getSignOutUseCase(gh<_i662.AuthRepository>()),
    );
    gh.factory<_i424.LoginBloc>(
      () => _i424.LoginBloc(
        loginWithEmailUseCase: gh<_i662.LoginWithEmailUseCase>(),
        loginWithGoogleUseCase: gh<_i662.LoginWithGoogleUseCase>(),
      ),
    );
    gh.factory<_i217.GetWeatherByLocationUseCase>(
      () => registerModule.getGetWeatherByLocationUseCase(
        gh<_i217.WeatherRepository>(),
        gh<_i494.LocationService>(),
      ),
    );
    gh.factory<_i806.RegisterBloc>(
      () => _i806.RegisterBloc(
        registerWithEmailUseCase: gh<_i662.RegisterWithEmailUseCase>(),
        registerWithGoogleUseCase: gh<_i662.RegisterWithGoogleUseCase>(),
      ),
    );
    gh.factory<_i217.GetWeatherUseCase>(
      () => registerModule.getGetWeatherUseCase(gh<_i217.WeatherRepository>()),
    );
    gh.factory<_i217.SearchLocationsUseCase>(
      () => registerModule.getSearchLocationsUseCase(
        gh<_i217.WeatherRepository>(),
      ),
    );
    gh.factory<_i217.GetSavedCitiesUseCase>(
      () => registerModule.getGetSavedCitiesUseCase(
        gh<_i217.WeatherRepository>(),
      ),
    );
    gh.factory<_i217.SaveLocationUseCase>(
      () =>
          registerModule.getSaveLocationUseCase(gh<_i217.WeatherRepository>()),
    );
    gh.factory<_i217.RemoveSavedCitiesUseCase>(
      () => registerModule.getRemoveSavedCitiesUseCase(
        gh<_i217.WeatherRepository>(),
      ),
    );
    gh.factory<_i217.GetWeatherForSavedLocationUseCase>(
      () => registerModule.getGetWeatherForSavedLocationUseCase(
        gh<_i217.WeatherRepository>(),
      ),
    );
    gh.factory<_i64.SavedCitiesBloc>(
      () => _i64.SavedCitiesBloc(
        gh<_i217.SearchLocationsUseCase>(),
        gh<_i217.GetSavedCitiesUseCase>(),
        gh<_i217.SaveLocationUseCase>(),
        gh<_i217.RemoveSavedCitiesUseCase>(),
        gh<_i217.GetWeatherForSavedLocationUseCase>(),
      ),
    );
    gh.factory<_i55.HomeBloc>(
      () => _i55.HomeBloc(
        gh<_i9.GetWeatherUseCase>(),
        gh<_i584.GetWeatherByLocationUseCase>(),
        gh<_i337.GetWeatherForSavedLocationUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i461.RegisterModule {}
