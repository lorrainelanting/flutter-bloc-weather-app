import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginTitle;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginButton;

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Login with Google'**
  String get loginWithGoogle;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Register'**
  String get dontHaveAccount;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerTitle;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerButton;

  /// No description provided for @registerWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Register with Google'**
  String get registerWithGoogle;

  /// No description provided for @passwordMinimumLength.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters.'**
  String get passwordMinimumLength;

  /// No description provided for @passwordStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Password strength: {strength}'**
  String passwordStrengthLabel(String strength);

  /// No description provided for @passwordStrengthWeak.
  ///
  /// In en, this message translates to:
  /// **'Weak'**
  String get passwordStrengthWeak;

  /// No description provided for @passwordStrengthFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get passwordStrengthFair;

  /// No description provided for @passwordStrengthStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong'**
  String get passwordStrengthStrong;

  /// No description provided for @dashboardWeatherTitle.
  ///
  /// In en, this message translates to:
  /// **'Weather'**
  String get dashboardWeatherTitle;

  /// No description provided for @dashboardSavedCitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved Cities'**
  String get dashboardSavedCitiesTitle;

  /// No description provided for @dashboardSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get dashboardSettingsTitle;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get tabSaved;

  /// No description provided for @tabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get tabSettings;

  /// No description provided for @homeScreenPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Home Screen - Weather Forecast'**
  String get homeScreenPlaceholder;

  /// No description provided for @savedCitiesPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Saved Cities Screen'**
  String get savedCitiesPlaceholder;

  /// No description provided for @settingsAccountUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Account information unavailable'**
  String get settingsAccountUnavailable;

  /// No description provided for @settingsTemperatureUnit.
  ///
  /// In en, this message translates to:
  /// **'Temperature Unit'**
  String get settingsTemperatureUnit;

  /// No description provided for @settingsDefaultLocation.
  ///
  /// In en, this message translates to:
  /// **'Default Location'**
  String get settingsDefaultLocation;

  /// No description provided for @settingsDeviceLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'Uses your device\'s current location for weather.'**
  String get settingsDeviceLocationDescription;

  /// No description provided for @settingsEditLocation.
  ///
  /// In en, this message translates to:
  /// **'Edit default location'**
  String get settingsEditLocation;

  /// No description provided for @settingsUseDeviceLocation.
  ///
  /// In en, this message translates to:
  /// **'Use device location'**
  String get settingsUseDeviceLocation;

  /// No description provided for @settingsChooseLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose a default location'**
  String get settingsChooseLocation;

  /// No description provided for @settingsPreferenceError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load or save preferences: {message}'**
  String settingsPreferenceError(String message);

  /// No description provided for @savedCitiesSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a city or place'**
  String get savedCitiesSearchHint;

  /// No description provided for @savedCitiesNoResults.
  ///
  /// In en, this message translates to:
  /// **'No locations found'**
  String get savedCitiesNoResults;

  /// No description provided for @savedCitiesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved cities yet'**
  String get savedCitiesEmptyTitle;

  /// No description provided for @savedCitiesEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Search for a location to add its weather.'**
  String get savedCitiesEmptyMessage;

  /// No description provided for @savedCitiesAddLocation.
  ///
  /// In en, this message translates to:
  /// **'Add location'**
  String get savedCitiesAddLocation;

  /// No description provided for @savedCitiesRemoveSelected.
  ///
  /// In en, this message translates to:
  /// **'Remove selected'**
  String get savedCitiesRemoveSelected;

  /// No description provided for @savedCitiesWeatherUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Weather preview unavailable'**
  String get savedCitiesWeatherUnavailable;

  /// No description provided for @savedCitiesUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Updated {value}'**
  String savedCitiesUpdatedAt(String value);

  /// No description provided for @weatherFeelsLike.
  ///
  /// In en, this message translates to:
  /// **'Feels like {value}'**
  String weatherFeelsLike(String value);

  /// No description provided for @weatherHumidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity {value}%'**
  String weatherHumidity(String value);

  /// No description provided for @weatherWind.
  ///
  /// In en, this message translates to:
  /// **'Wind {value} m/s'**
  String weatherWind(String value);

  /// No description provided for @forecastToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get forecastToday;

  /// No description provided for @forecastTitle.
  ///
  /// In en, this message translates to:
  /// **'Next 5 days'**
  String get forecastTitle;

  /// No description provided for @forecastTemperatureRange.
  ///
  /// In en, this message translates to:
  /// **'{max} / {min}'**
  String forecastTemperatureRange(String max, String min);

  /// No description provided for @weatherRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get weatherRetry;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access is needed to show the weather for your area. Please enable it in your device settings.'**
  String get locationPermissionDenied;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
