import 'dart:convert';

import 'package:mobile_app_project/BrainyBee/routines/hub/data/quote_web_service.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/quote_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Gives the quote of the day.
///
/// The quote is fetched once per day and saved on the device. Opening the hub
/// again the same day uses the saved quote (no network call). If the network
/// fails, the last saved quote is shown instead.
class QuoteRepository {
  QuoteRepository(this._service, this._prefs);

  static const String _key = 'daily_quote_v1';

  final QuoteWebService _service;
  final SharedPreferences _prefs;

  Future<Quote> getTodayQuote() async {
    final today = _todayKey();
    final cached = _readCache();

    if (cached != null && cached.date == today) return cached;

    try {
      final fresh = await _service.fetchToday(today);
      await _prefs.setString(_key, jsonEncode(fresh.toMap()));
      return fresh;
    } catch (_) {
      if (cached != null) return cached;
      rethrow;
    }
  }

  Quote? _readCache() {
    final raw = _prefs.getString(_key);
    if (raw == null) return null;
    try {
      return Quote.fromMap(Map<String, dynamic>.from(jsonDecode(raw) as Map));
    } catch (_) {
      return null;
    }
  }

  static String _todayKey() {
    final now = DateTime.now();
    final month = now.month.toString().padLeft(2, '0');
    final day = now.day.toString().padLeft(2, '0');
    return '${now.year}-$month-$day';
  }
}