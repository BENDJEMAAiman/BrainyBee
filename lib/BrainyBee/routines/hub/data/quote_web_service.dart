import 'package:dio/dio.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/quote_model.dart';

/// Talks to the external service: the free ZenQuotes API (no key needed).
/// GET https://zenquotes.io/api/today  ->  [{"q": "...", "a": "..."}]
class QuoteWebService {
  QuoteWebService([Dio? dio])
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: 'https://zenquotes.io/api',
                connectTimeout: const Duration(seconds: 8),
                receiveTimeout: const Duration(seconds: 8),
              ),
            );

  final Dio _dio;

  /// Fetches today's quote. Throws if the network or the response fails.
  Future<Quote> fetchToday(String dateKey) async {
    final response = await _dio.get('/today');
    final list = response.data as List<dynamic>;
    final first = Map<String, dynamic>.from(list.first as Map);

    return Quote(
      text: (first['q'] as String).trim(),
      author: (first['a'] as String? ?? '').trim(),
      date: dateKey,
    );
  }
}