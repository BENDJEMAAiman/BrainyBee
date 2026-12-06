
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app_project/BrainyBee/quiz/data/oak_quiz_repository.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_state.dart';

class OakQuizCubit extends Cubit<OakQuizState> {
  final OakQuizRepository repository;

  OakQuizCubit(this.repository) : super(const OakQuizInitial());

  Future<void> loadLessons({
    required String keyStage,
    required String subject,
  }) async {
    emit(const OakQuizLoading());

    try {
      final lessons = await repository.fetchLessons(
        keyStage: keyStage,
        subject: subject,
      );

      emit(OakQuizLoaded(lessons));
    } catch (error) {
      emit(OakQuizError(error.toString()));
    }
  }
}
