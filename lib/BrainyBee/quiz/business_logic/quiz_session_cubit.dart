import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_answer.dart';

import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_answer_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

class QuizSessionCubit extends Cubit<QuizSessionState> {
  QuizSessionCubit() : super(const QuizSessionInitial());

  // 1. Start a quiz session.
  bool startSession({
    required OakLessonModel lesson,
    required String subject,
    required String quizType,
    List<OakQuestionModel>? questions,
  }) {
    final normalizedType = quizType.toLowerCase();

    late final List<OakQuestionModel> originalQuestions;

    if (normalizedType == 'starter') {
      originalQuestions = lesson.starterQuiz;
    } else if (normalizedType == 'exit') {
      originalQuestions = lesson.exitQuiz;
    } else {
      throw ArgumentError('Invalid quiz type. Use starter or exit.');
    }

    // Use the provided questions for retry sessions.
    // Otherwise, use the original quiz questions.
    final sessionQuestions = questions ?? originalQuestions;

    if (sessionQuestions.isEmpty) {
      return false;
    }

    emit(
      QuizSessionInProgress(
        subject: subject,
        lesson: lesson,
        quizType: normalizedType,
        questions: sessionQuestions,
        currentQuestionIndex: 0,
        answers: List.generate(
          sessionQuestions.length,
          (_) => const QuizSessionAnswer.empty(),
        ),
      ),
    );

    return true;
  }

  // 2. Submit a multiple-choice answer.
  void submitMultipleChoiceAnswer(List<int> selectedIndices) {
    final session = _currentSession;

    if (session == null || !session.currentQuestion.isMultipleChoice) {
      return;
    }

    final answers = session.currentQuestion.answers;

    final correctIndices = <int>{
      for (int i = 0; i < answers.length; i++)
        if (answers[i].distractor == false) i,
    };

    final selectedSet = selectedIndices.toSet();

    final isCorrect =
        correctIndices.isNotEmpty &&
        selectedIndices.length == selectedSet.length &&
        selectedSet.length == correctIndices.length &&
        selectedSet.containsAll(correctIndices) &&
        selectedSet.every((index) => index >= 0 && index < answers.length);

    _submitAnswer(
      session,
      QuizSessionAnswer(
        selectedAnswerIndices: List.unmodifiable(selectedIndices),
        isCorrect: isCorrect,
      ),
    );
  }

  // 3. Submit a short-answer response.
  void submitShortAnswer(String text) {
    final session = _currentSession;

    if (session == null || !session.currentQuestion.isShortAnswer) {
      return;
    }

    final normalizedInput = text.trim().toLowerCase();

    final correctAnswers = session.currentQuestion.answers
        .where((answer) => answer.distractor != true)
        .map((answer) => answer.textContent)
        .whereType<String>();

    final isCorrect =
        normalizedInput.isNotEmpty &&
        correctAnswers.any(
          (answer) => answer.trim().toLowerCase() == normalizedInput,
        );

    _submitAnswer(
      session,
      QuizSessionAnswer(textAnswer: text, isCorrect: isCorrect),
    );
  }

  // 4. Submit matching pairs.
  void submitMatchAnswer(Map<int, int> matchPairs) {
    final session = _currentSession;

    if (session == null || !session.currentQuestion.isMatch) {
      return;
    }

    final answers = session.currentQuestion.answers;

    final validIndices = List.generate(
      answers.length,
      (index) => index,
    ).toSet();

    final isCorrect =
        matchPairs.length == answers.length &&
        matchPairs.keys.toSet().containsAll(validIndices) &&
        matchPairs.values.toSet().length == answers.length &&
        matchPairs.values.toSet().containsAll(validIndices) &&
        matchPairs.entries.every((pair) {
          final expected = answers[pair.key].correctChoice;
          final selected = answers[pair.value].correctChoice;

          if (expected == null || selected == null) {
            return false;
          }

          return _sameMatchContent(expected, selected);
        });

    _submitAnswer(
      session,
      QuizSessionAnswer(
        matchPairs: Map.unmodifiable(matchPairs),
        isCorrect: isCorrect,
      ),
    );
  }

  // 5. Submit an ordered sequence.
  void submitOrderAnswer(List<int> orderedIndices) {
    final session = _currentSession;

    if (session == null || !session.currentQuestion.isOrder) {
      return;
    }

    final answers = session.currentQuestion.answers;

    final hasValidOrders = answers.every((answer) => answer.order != null);

    final expectedIndices = List.generate(answers.length, (index) => index)
      ..sort((a, b) => answers[a].order!.compareTo(answers[b].order!));

    final isCorrect =
        hasValidOrders &&
        orderedIndices.length == expectedIndices.length &&
        orderedIndices.toSet().length == orderedIndices.length &&
        orderedIndices.toSet().containsAll(expectedIndices) &&
        _sameIndices(orderedIndices, expectedIndices);

    _submitAnswer(
      session,
      QuizSessionAnswer(
        orderedAnswerIndices: List.unmodifiable(orderedIndices),
        isCorrect: isCorrect,
      ),
    );
  }

  // 6. Store the submitted answer and update the session.
  void _submitAnswer(QuizSessionInProgress session, QuizSessionAnswer answer) {
    if (session.isAnswerSubmitted) {
      return;
    }

    final updatedAnswers = List<QuizSessionAnswer>.of(session.answers);

    updatedAnswers[session.currentQuestionIndex] = answer;

    emit(
      QuizSessionInProgress(
        subject: session.subject,
        lesson: session.lesson,
        quizType: session.quizType,
        questions: session.questions,
        currentQuestionIndex: session.currentQuestionIndex,
        answers: updatedAnswers,
        isAnswerSubmitted: true,
        isCurrentAnswerCorrect: answer.isCorrect,
      ),
    );
  }

  // 7. Move to the next question or complete the session.
  void nextQuestion() {
    final session = _currentSession;

    if (session == null || !session.isAnswerSubmitted) {
      return;
    }

    if (session.currentQuestionIndex == session.totalQuestions - 1) {
      emit(
        QuizSessionCompleted(
          lesson: session.lesson,
          quizType: session.quizType,
          questions: session.questions,
          answers: session.answers,
          totalQuestions: session.totalQuestions,
          correctAnswers: session.correctAnswers,
          subject: session.subject,
        ),
      );

      return;
    }

    emit(
      QuizSessionInProgress(
        lesson: session.lesson,
        quizType: session.quizType,
        questions: session.questions,
        currentQuestionIndex: session.currentQuestionIndex + 1,
        answers: session.answers,
        subject: session.subject,
      ),
    );
  }

  // Current active session, if one exists.
  QuizSessionInProgress? get _currentSession {
    if (state is QuizSessionInProgress) {
      return state as QuizSessionInProgress;
    }

    return null;
  }

  // Compare matching answer content.
  bool _sameMatchContent(
    OakAnswerContentModel first,
    OakAnswerContentModel second,
  ) {
    return jsonEncode(first.toJson()) == jsonEncode(second.toJson());
  }

  // Compare two integer sequences.
  bool _sameIndices(List<int> first, List<int> second) {
    if (first.length != second.length) {
      return false;
    }

    for (int i = 0; i < first.length; i++) {
      if (first[i] != second[i]) {
        return false;
      }
    }

    return true;
  }
}
