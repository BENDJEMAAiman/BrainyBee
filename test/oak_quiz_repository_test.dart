
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/core/network/dio_client.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_web_service.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';

void main() {
  const apiKey = String.fromEnvironment('OAK_API_KEY');

  test(
    'Discover available Oak KS1 subjects',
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

      // Existing subjects + additional subjects to investigate.
      const subjects = {
        'Math': 'maths',
        'Sport': 'physical-education',
        'English': 'english',
        'Science': 'science',
        'Art & Design': 'art',
        'Computing': 'computing',
        'Geography': 'geography',
        'History': 'history',
        'Music': 'music',
        'Religious Education': 'religious-education',
        'French': 'french',
        'Spanish': 'spanish',
        'Design & Technology': 'design-technology',
        'Cooking & Nutrition': 'cooking-nutrition',
        'RSHE': 'rshe',
      };

      print('\n========== OAK KS1 SUBJECT DISCOVERY ==========\n');

      for (final entry in subjects.entries) {
        final name = entry.key;
        final subject = entry.value;

        try {
          final lessons = await repository.fetchLessons(
            keyStage: 'ks1',
            subject: subject,
          );

          final usableLessons = lessons
              .where((lesson) => lesson.totalQuestions > 0)
              .toList();

          final totalQuestions = lessons.fold<int>(
            0,
            (total, lesson) => total + lesson.totalQuestions,
          );

          print('SUBJECT: $name ($subject)');
          print('STATUS: ${usableLessons.isNotEmpty ? "AVAILABLE" : "EMPTY"}');
          print('Lessons: ${lessons.length}');
          print('Usable lessons: ${usableLessons.length}');
          print('Total questions: $totalQuestions');

          if (usableLessons.isNotEmpty) {
            print('Example: ${usableLessons.first.lessonTitle}');
          }
        } catch (error) {
          print('SUBJECT: $name ($subject)');
          print('STATUS: FAILED');
          print('Reason: $error');
        }

        print('-----------------------------------------------');
      }

      print('\n========== DISCOVERY COMPLETE ==========\n');
    },
    timeout: const Timeout(Duration(seconds: 300)),
  );
}
