
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';

abstract class OakQuizState {
  const OakQuizState();
}

class OakQuizInitial extends OakQuizState {
  const OakQuizInitial();
}

class OakQuizLoading extends OakQuizState {
  const OakQuizLoading();
}

class OakQuizLoaded extends OakQuizState {
  final List<OakLessonModel> lessons;

  const OakQuizLoaded(this.lessons);
}

class OakQuizError extends OakQuizState {
  final String message;

  const OakQuizError(this.message);
}
