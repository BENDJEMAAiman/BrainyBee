
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';

enum QuizType {
  starter,
  exit,
}

class QuizSessionArguments {
  final OakLessonModel lesson;
  final QuizType quizType;

  const QuizSessionArguments({
    required this.lesson,
    required this.quizType,
  });
}
