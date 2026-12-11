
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
  final String subject;

  const QuizSessionInProgress({
    required this.lesson,
    required this.quizType,
    required this.questions,
    required this.currentQuestionIndex,
    required this.answers,
    this.isAnswerSubmitted = false,
    this.isCurrentAnswerCorrect,
    required this.subject,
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

  // Original quiz data, preserved for review.
  final List<OakQuestionModel> questions;
  final List<QuizSessionAnswer> answers;

  final int totalQuestions;
  final int correctAnswers;
  final String subject;

  const QuizSessionCompleted({
    required this.lesson,
    required this.quizType,
    required this.questions,
    required this.answers,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.subject,
  });

  double get scorePercentage =>
      totalQuestions == 0 ? 0 : (correctAnswers / totalQuestions) * 100;

  // Number of incorrect answers.
  int get incorrectAnswers => totalQuestions - correctAnswers;

  // Original question indices answered incorrectly.
  List<int> get incorrectQuestionIndices {
    return [
      for (int i = 0; i < answers.length; i++)
        if (answers[i].isCorrect == false) i,
    ];
  }

  // The actual questions answered incorrectly.
  List<OakQuestionModel> get incorrectQuestions {
    return incorrectQuestionIndices
        .map((index) => questions[index])
        .toList();
  }

  bool get hasMistakes => incorrectAnswers > 0;
}
