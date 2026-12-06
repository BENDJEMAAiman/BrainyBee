
import 'oak_question_model.dart';

class OakLessonModel {
  final String lessonSlug;
  final String lessonTitle;
  final List<OakQuestionModel> starterQuiz;
  final List<OakQuestionModel> exitQuiz;

  const OakLessonModel({
    required this.lessonSlug,
    required this.lessonTitle,
    required this.starterQuiz,
    required this.exitQuiz,
  });

  factory OakLessonModel.fromJson(Map<String, dynamic> json) {
    return OakLessonModel(
      lessonSlug: json['lessonSlug'] as String? ?? '',
      lessonTitle: json['lessonTitle'] as String? ?? '',
      starterQuiz: (json['starterQuiz'] as List<dynamic>? ?? [])
          .whereType<Map>()
          .map(
            (question) => OakQuestionModel.fromJson(
              Map<String, dynamic>.from(question),
            ),
          )
          .toList(),
      exitQuiz: (json['exitQuiz'] as List<dynamic>? ?? [])
          .whereType<Map>()
          .map(
            (question) => OakQuestionModel.fromJson(
              Map<String, dynamic>.from(question),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'lessonSlug': lessonSlug,
      'lessonTitle': lessonTitle,
      'starterQuiz':
          starterQuiz.map((question) => question.toJson()).toList(),
      'exitQuiz': exitQuiz.map((question) => question.toJson()).toList(),
    };
  }

  int get totalQuestions => starterQuiz.length + exitQuiz.length;

  bool get hasStarterQuiz => starterQuiz.isNotEmpty;

  bool get hasExitQuiz => exitQuiz.isNotEmpty;
}
