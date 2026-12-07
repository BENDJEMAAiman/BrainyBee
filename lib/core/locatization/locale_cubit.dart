import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the app language ('en' or 'ar') and remembers it between launches.
class LocaleCubit extends Cubit<Locale> {
  LocaleCubit(this._prefs) : super(Locale(_prefs.getString(_key) ?? 'en'));

  static const String _key = 'app_locale';

  final SharedPreferences _prefs;

  Future<void> setLanguage(String languageCode) async {
    emit(Locale(languageCode));
    await _prefs.setString(_key, languageCode);
  }
}