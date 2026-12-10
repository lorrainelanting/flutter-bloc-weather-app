// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Login';

  @override
  String get loginButton => 'Login';

  @override
  String get loginWithGoogle => 'Login with Google';

  @override
  String get dontHaveAccount => 'Don\'t have an account? Register';

  @override
  String get registerTitle => 'Register';

  @override
  String get registerButton => 'Register';

  @override
  String get registerWithGoogle => 'Register with Google';

  @override
  String get passwordMinimumLength => 'Use at least 6 characters.';

  @override
  String passwordStrengthLabel(String strength) {
    return 'Password strength: $strength';
  }

  @override
  String get passwordStrengthWeak => 'Weak';

  @override
  String get passwordStrengthFair => 'Fair';

  @override
  String get passwordStrengthStrong => 'Strong';

  @override
  String get dashboardWeatherTitle => 'Weather';

  @override
  String get dashboardSavedCitiesTitle => 'Saved Cities';

  @override
  String get dashboardSettingsTitle => 'Settings';

  @override
  String get tabHome => 'Home';

  @override
  String get tabSaved => 'Saved';

  @override
  String get tabSettings => 'Settings';

  @override
  String get homeScreenPlaceholder => 'Home Screen - Weather Forecast';

  @override
  String get savedCitiesPlaceholder => 'Saved Cities Screen';

  @override
  String get settingsAccountUnavailable => 'Account information unavailable';

  @override
  String get settingsTemperatureUnit => 'Temperature Unit';

  @override
  String get settingsDefaultLocation => 'Default Location';

  @override
  String get settingsDeviceLocationDescription =>
      'Uses your device\'s current location for weather.';

  @override
  String get settingsEditLocation => 'Edit default location';

  @override
  String get settingsUseDeviceLocation => 'Use device location';

  @override
  String get settingsChooseLocation => 'Choose a default location';

  @override
  String settingsPreferenceError(String message) {
    return 'Couldn\'t load or save preferences: $message';
  }

  @override
  String get savedCitiesSearchHint => 'Search for a city or place';

  @override
  String get savedCitiesNoResults => 'No locations found';

  @override
  String get savedCitiesEmptyTitle => 'No saved cities yet';

  @override
  String get savedCitiesEmptyMessage =>
      'Search for a location to add its weather.';

  @override
  String get savedCitiesAddLocation => 'Add location';

  @override
  String get savedCitiesRemoveSelected => 'Remove selected';

  @override
  String get savedCitiesWeatherUnavailable => 'Weather preview unavailable';

  @override
  String savedCitiesUpdatedAt(String value) {
    return 'Updated $value';
  }

  @override
  String weatherFeelsLike(String value) {
    return 'Feels like $value';
  }

  @override
  String weatherHumidity(String value) {
    return 'Humidity $value%';
  }

  @override
  String weatherWind(String value) {
    return 'Wind $value m/s';
  }

  @override
  String get forecastToday => 'Today';

  @override
  String get forecastTitle => 'Next 5 days';

  @override
  String forecastTemperatureRange(String max, String min) {
    return '$max / $min';
  }

  @override
  String get weatherRetry => 'Retry';

  @override
  String get locationPermissionDenied =>
      'Location access is needed to show the weather for your area. Please enable it in your device settings.';

  @override
  String get signOut => 'Sign out';
}
