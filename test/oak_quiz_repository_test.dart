
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/core/network/dio_client.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';

void main() {
  const apiKey = String.fromEnvironment('OAK_API_KEY');

  test(
    'Fetch KS2 Science lessons from Oak API',
    () async {
      if (apiKey.isEmpty) {
        throw StateError('Oak API key was not provided.');
      }

      final dioClient = DioClient(
        baseUrl: 'https://open-api.thenational.academy',
      );

      final webService = OakQuizWebService(
        dioClient: dioClient,
        apiKey: apiKey,
      );

      final repository = OakQuizRepository(
        webService: webService,
      );

      final lessons = await repository.fetchLessons(
        keyStage: 'ks2',
        subject: 'science',
      );

      expect(lessons, isNotEmpty);

      print('Number of lessons: ${lessons.length}');

      for (final lesson in lessons.take(3)) {
        print('Lesson: ${lesson.lessonTitle}');
        print('Starter questions: ${lesson.starterQuiz.length}');
        print('Exit questions: ${lesson.exitQuiz.length}');
        print('-----------------------------');
      }
    },
    timeout: const Timeout(Duration(seconds: 60)),
  );
}
