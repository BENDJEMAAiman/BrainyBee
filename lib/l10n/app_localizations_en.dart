// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'Language';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get quoteOfTheDay => 'Quote of the day';

  @override
  String get quoteLoading => 'Loading the quote of the day...';

  @override
  String get quoteError => 'Could not load the quote. Tap to retry.';
}
