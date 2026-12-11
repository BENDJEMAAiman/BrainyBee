import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';

class FakeOakQuizRepository extends Fake implements OakQuizRepository {
  final List<OakLessonModel> lessons;
  final Exception? exception;

  FakeOakQuizRepository({this.lessons = const [], this.exception});

  @override
  Future<List<OakLessonModel>> fetchLessons({
    required String keyStage,
    required String subject,
  }) async {
    if (exception != null) {
      throw exception!;
    }

    return lessons;
  }
}

void main() {
  final testLesson = OakLessonModel(
    lessonSlug: 'different-surfaces',
    lessonTitle: 'Different surfaces',
    starterQuiz: [],
    exitQuiz: [],
  );
  group('OakQuizCubit', () {
    blocTest<OakQuizCubit, OakQuizState>(
      'emits [OakQuizLoading, OakQuizLoaded] with the fetched lessons',
      build: () => OakQuizCubit(FakeOakQuizRepository(lessons: [testLesson])),
      act: (cubit) => cubit.loadLessons(keyStage: 'ks2', subject: 'science'),
      expect: () => [
        isA<OakQuizLoading>(),
        isA<OakQuizLoaded>().having((state) => state.lessons, 'lessons', [
          testLesson,
        ]),
      ],
    );

    blocTest<OakQuizCubit, OakQuizState>(
      'emits [OakQuizLoading, OakQuizError] when fetching fails',
      build: () => OakQuizCubit(
        FakeOakQuizRepository(exception: Exception('Failed to fetch lessons')),
      ),
      act: (cubit) => cubit.loadLessons(keyStage: 'ks2', subject: 'science'),
      expect: () => [isA<OakQuizLoading>(), isA<OakQuizError>()],
    );
  });
}
