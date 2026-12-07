import 'package:dio/dio.dart';
import 'package:mobile_app_project/core/network/dio_client.dart';

class OakQuizWebService {
  final DioClient _dioClient;
  final String _apiKey;

  OakQuizWebService({
  required DioClient dioClient,
  required String apiKey,
})  : _dioClient = dioClient,
      _apiKey = apiKey;

  Future<dynamic> getQuestions({
    required String keyStage,
    required String subject,
  }) async {
    final response = await _dioClient.dio.get(
      '/api/v1/key-stages/${Uri.encodeComponent(keyStage)}'
      '/subject/${Uri.encodeComponent(subject)}/questions',
      options: Options(headers: {'Authorization': 'Bearer $_apiKey'}),
    );

    return response.data;
  }
}
