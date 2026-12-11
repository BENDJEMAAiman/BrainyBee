
import 'package:dio/dio.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';

class OakQuizRepository {
  final OakQuizWebService webService;

  const OakQuizRepository({
    required this.webService,
  });

  Future<List<OakLessonModel>> fetchLessons({
    required String keyStage,
    required String subject,
  }) async {
    try {
      final response = await webService.getQuestions(
        keyStage: keyStage,
        subject: subject,
      );

      if (response is! List) {
        throw const FormatException(
          'Invalid Oak API response: expected a list of lessons.',
        );
      }

      return response.map((lesson) {
        if (lesson is! Map) {
          throw const FormatException(
            'Invalid Oak API response: lesson must be an object.',
          );
        }

        return OakLessonModel.fromJson(
          Map<String, dynamic>.from(lesson),
        );
      }).toList();
    } on DioException catch (error) {
      final statusCode = error.response?.statusCode;

      if (statusCode == 401 || statusCode == 403) {
        throw Exception(
          'Oak API authentication failed. Check the API key.',
        );
      }

      if (statusCode != null) {
        throw Exception(
          'Oak API request failed with status code $statusCode.',
        );
      }

      throw Exception(
        'Could not connect to Oak API. Check your internet connection.',
      );
    }
  }
}
