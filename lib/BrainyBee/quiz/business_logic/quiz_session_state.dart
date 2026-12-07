
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/quiz_session_answer.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

abstract class QuizSessionState {
  const QuizSessionState();
}

class QuizSessionInitial extends QuizSessionState {
  const QuizSessionInitial();
}

class QuizSessionInProgress extends QuizSessionState {
  final OakLessonModel lesson;
  final String quizType;
  final List<OakQuestionModel> questions;

  final int currentQuestionIndex;
  final List<QuizSessionAnswer> answers;

  final bool isAnswerSubmitted;
  final bool? isCurrentAnswerCorrect;

  const QuizSessionInProgress({
    required this.lesson,
    required this.quizType,
    required this.questions,
    required this.currentQuestionIndex,
    required this.answers,
    this.isAnswerSubmitted = false,
    this.isCurrentAnswerCorrect,
  });

  OakQuestionModel get currentQuestion =>
      questions[currentQuestionIndex];

  int get totalQuestions => questions.length;

  int get answeredQuestions =>
    answers.where((answer) => answer.isCorrect != null).length;

  int get correctAnswers =>
      answers.where((answer) => answer.isCorrect == true).length;

  double get progress =>
      totalQuestions == 0 ? 0 : answeredQuestions / totalQuestions;
}

class QuizSessionCompleted extends QuizSessionState {
  final OakLessonModel lesson;
  final String quizType;
  final int totalQuestions;
  final int correctAnswers;

  const QuizSessionCompleted({
    required this.lesson,
    required this.quizType,
    required this.totalQuestions,
    required this.correctAnswers,
  });

  double get scorePercentage =>
      totalQuestions == 0 ? 0 : (correctAnswers / totalQuestions) * 100;
}
