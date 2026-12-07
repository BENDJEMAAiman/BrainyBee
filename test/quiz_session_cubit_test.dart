
import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_answer_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

// Test lesson factory.
OakLessonModel createLesson({
  List<OakQuestionModel> starterQuiz = const [],
  List<OakQuestionModel> exitQuiz = const [],
}) {
  return OakLessonModel(
    lessonSlug: 'test-lesson',
    lessonTitle: 'Test Lesson',
    starterQuiz: starterQuiz,
    exitQuiz: exitQuiz,
  );
}

// Multiple-choice question fixture.
OakQuestionModel createMultipleChoiceQuestion() {
  return const OakQuestionModel(
    question: 'Select the correct answers.',
    questionType: 'multiple-choice',
    answers: [
      OakAnswerModel(
        type: 'text',
        content: 'Correct A',
        distractor: false,
      ),
      OakAnswerModel(
        type: 'text',
        content: 'Wrong answer',
        distractor: true,
      ),
      OakAnswerModel(
        type: 'text',
        content: 'Correct B',
        distractor: false,
      ),
    ],
  );
}

// Short-answer question fixture.
OakQuestionModel createShortAnswerQuestion() {
  return const OakQuestionModel(
    question: 'Complete the sentence.',
    questionType: 'short-answer',
    answers: [
      OakAnswerModel(
        type: 'text',
        content: 'sixth',
      ),
    ],
  );
}

// Matching question fixture.
OakQuestionModel createMatchQuestion() {
  return const OakQuestionModel(
    question: 'Match the expressions to their sums.',
    questionType: 'match',
    answers: [
      OakAnswerModel(
        matchOption: OakAnswerContentModel(
          type: 'text',
          content: '1 + 1',
        ),
        correctChoice: OakAnswerContentModel(
          type: 'text',
          content: '2',
        ),
      ),
      OakAnswerModel(
        matchOption: OakAnswerContentModel(
          type: 'text',
          content: '2 + 1',
        ),
        correctChoice: OakAnswerContentModel(
          type: 'text',
          content: '3',
        ),
      ),
    ],
  );
}

// Ordering question fixture.
OakQuestionModel createOrderQuestion() {
  return const OakQuestionModel(
    question: 'Arrange the items in the correct order.',
    questionType: 'order',
    answers: [
      OakAnswerModel(
        type: 'text',
        content: 'B',
        order: 2,
      ),
      OakAnswerModel(
        type: 'text',
        content: 'A',
        order: 1,
      ),
    ],
  );
}

void main() {
  group('QuizSessionCubit', () {
    // 1. Starting a session.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'starts a starter quiz successfully',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createMultipleChoiceQuestion()],
          ),
          quizType: 'starter',
        );
      },
      expect: () => [
        isA<QuizSessionInProgress>()
            .having((state) => state.currentQuestionIndex, 'index', 0)
            .having((state) => state.totalQuestions, 'total', 1)
            .having((state) => state.quizType, 'type', 'starter'),
      ],
    );

    blocTest<QuizSessionCubit, QuizSessionState>(
      'returns false when the selected quiz is empty',
      build: QuizSessionCubit.new,
      act: (cubit) {
        expect(
          cubit.startSession(
            lesson: createLesson(),
            quizType: 'starter',
          ),
          isFalse,
        );
      },
      expect: () => [],
    );

    // 2. Multiple-choice validation.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'accepts all correct multiple-choice selections',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createMultipleChoiceQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitMultipleChoiceAnswer([0, 2]);
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>()
            .having(
              (state) => state.isAnswerSubmitted,
              'submitted',
              true,
            )
            .having(
              (state) => state.isCurrentAnswerCorrect,
              'correct',
              true,
            )
            .having(
              (state) => state.correctAnswers,
              'correct answers',
              1,
            ),
      ],
    );

    blocTest<QuizSessionCubit, QuizSessionState>(
      'rejects an incorrect multiple-choice selection',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createMultipleChoiceQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitMultipleChoiceAnswer([0]);
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          false,
        ),
      ],
    );

    // 3. Short-answer validation.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'accepts short answers regardless of capitalization or surrounding spaces',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createShortAnswerQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitShortAnswer('  SIXTH  ');
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          true,
        ),
      ],
    );

    // 4. Matching validation.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'accepts correctly matched pairs',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createMatchQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitMatchAnswer({
          0: 0,
          1: 1,
        });
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          true,
        ),
      ],
    );

    blocTest<QuizSessionCubit, QuizSessionState>(
      'rejects incorrectly matched pairs',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createMatchQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitMatchAnswer({
          0: 1,
          1: 0,
        });
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          false,
        ),
      ],
    );

    // 5. Ordering validation.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'accepts the correct ordering',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createOrderQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitOrderAnswer([1, 0]);
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          true,
        ),
      ],
    );

    blocTest<QuizSessionCubit, QuizSessionState>(
      'rejects an incorrect ordering',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createOrderQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitOrderAnswer([0, 1]);
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          false,
        ),
      ],
    );

    // 6. Session progression.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'completes the session after the final question',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createShortAnswerQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitShortAnswer('sixth');
        cubit.nextQuestion();
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>(),
        isA<QuizSessionCompleted>()
            .having(
              (state) => state.totalQuestions,
              'total questions',
              1,
            )
            .having(
              (state) => state.correctAnswers,
              'correct answers',
              1,
            )
            .having(
              (state) => state.scorePercentage,
              'score percentage',
              100,
            ),
      ],
    );

    // 7. Duplicate submission protection.
    blocTest<QuizSessionCubit, QuizSessionState>(
      'ignores a second submission for the same question',
      build: QuizSessionCubit.new,
      act: (cubit) {
        cubit.startSession(
          lesson: createLesson(
            starterQuiz: [createShortAnswerQuestion()],
          ),
          quizType: 'starter',
        );

        cubit.submitShortAnswer('sixth');
        cubit.submitShortAnswer('wrong');
      },
      expect: () => [
        isA<QuizSessionInProgress>(),
        isA<QuizSessionInProgress>().having(
          (state) => state.isCurrentAnswerCorrect,
          'correct',
          true,
        ),
      ],
    );
  });
}
