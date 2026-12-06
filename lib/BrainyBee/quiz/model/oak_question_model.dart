
import 'oak_answer_model.dart';
import 'oak_image_model.dart';

class OakQuestionModel {
  final String question;
  final String questionType;
  final OakImageModel? questionImage;
  final List<OakAnswerModel> answers;

  const OakQuestionModel({
    required this.question,
    required this.questionType,
    this.questionImage,
    required this.answers,
  });

  factory OakQuestionModel.fromJson(Map<String, dynamic> json) {
    return OakQuestionModel(
      question: json['question'] as String? ?? '',
      questionType: json['questionType'] as String? ?? '',
      questionImage: json['questionImage'] is Map
          ? OakImageModel.fromJson(
              Map<String, dynamic>.from(json['questionImage']),
            )
          : null,
      answers: (json['answers'] as List<dynamic>? ?? [])
          .whereType<Map>()
          .map(
            (answer) => OakAnswerModel.fromJson(
              Map<String, dynamic>.from(answer),
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question': question,
      'questionType': questionType,
      'questionImage': questionImage?.toJson(),
      'answers': answers.map((answer) => answer.toJson()).toList(),
    };
  }

  bool get hasImage => questionImage != null;

  bool get isMultipleChoice => questionType == 'multiple-choice';

  bool get isShortAnswer => questionType == 'short-answer';

  bool get isMatch => questionType == 'match';

  bool get isOrder => questionType == 'order';
}
