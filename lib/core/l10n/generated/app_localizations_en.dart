// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'B Platform';

  @override
  String get tabHome => 'Home';

  @override
  String get tabCompanies => 'Companies';

  @override
  String get tabJobs => 'Jobs';

  @override
  String get tabAbout => 'About';

  @override
  String get tabProfile => 'Profile';

  @override
  String get loading => 'Loading…';

  @override
  String get emptyTitle => 'Nothing here yet';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get errorNetwork => 'Can\'t reach the server. Check your connection.';

  @override
  String get errorTimeout => 'The server took too long to answer.';

  @override
  String get errorNotFound => 'We couldn\'t find this page.';

  @override
  String get errorUnauthorized => 'Please sign in again.';

  @override
  String get errorForbidden => 'You don\'t have access to this.';

  @override
  String get errorRateLimited =>
      'Too many requests. Please try again in a moment.';

  @override
  String get errorServer => 'The server had a problem. Please try again.';

  @override
  String get retry => 'Try again';

  @override
  String get offlineBanner => 'You\'re offline. Showing saved content.';

  @override
  String get notFoundRouteTitle => 'Page not found';

  @override
  String get goHome => 'Go to home';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArmenian => 'Հայերեն';

  @override
  String get languageRussian => 'Русский';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateRequiredBody =>
      'This version of the app is no longer supported. Please update it from Google Play.';

  @override
  String get imagePlaceholderLabel => 'Image';
}
