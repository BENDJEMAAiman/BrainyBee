import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_question_model.dart';

enum QuizType {
  starter,
  exit,
}

class QuizSessionArguments {
  final OakLessonModel lesson;
  final QuizType quizType;
  final String subject;
  final List<OakQuestionModel>? questions;

  const QuizSessionArguments({
    required this.lesson,
    required this.quizType,
    required this.subject,
    this.questions,
  });
}