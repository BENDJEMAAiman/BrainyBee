// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get language => 'اللغة';

  @override
  String get english => 'English';

  @override
  String get arabic => 'العربية';

  @override
  String get quoteOfTheDay => 'اقتباس اليوم';

  @override
  String get quoteLoading => 'جارٍ تحميل اقتباس اليوم...';

  @override
  String get quoteError => 'تعذر تحميل الاقتباس. اضغط للمحاولة مرة أخرى.';
}
