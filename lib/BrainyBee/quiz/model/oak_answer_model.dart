
import 'oak_image_model.dart';

class OakAnswerContentModel {
  final String type;
  final dynamic content;

  const OakAnswerContentModel({
    required this.type,
    required this.content,
  });

  factory OakAnswerContentModel.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String? ?? 'text';
    final rawContent = json['content'];

    dynamic parsedContent;

    if (type == 'image' && rawContent is Map) {
      parsedContent = OakImageModel.fromJson(
        Map<String, dynamic>.from(rawContent),
      );
    } else if (rawContent is String) {
      parsedContent = rawContent;
    }

    return OakAnswerContentModel(
      type: type,
      content: parsedContent,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'content': content is OakImageModel
          ? (content as OakImageModel).toJson()
          : content,
    };
  }

  String? get textContent => content is String ? content as String : null;

  OakImageModel? get imageContent =>
      content is OakImageModel ? content as OakImageModel : null;
}

class OakAnswerModel {
  final String? type;
  final dynamic content;
  final bool? distractor;
  final int? order;

  final OakAnswerContentModel? matchOption;
  final OakAnswerContentModel? correctChoice;

  const OakAnswerModel({
    this.type,
    this.content,
    this.distractor,
    this.order,
    this.matchOption,
    this.correctChoice,
  });

  factory OakAnswerModel.fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String?;
    final rawContent = json['content'];

    dynamic parsedContent;

    if (type == 'image' && rawContent is Map) {
      parsedContent = OakImageModel.fromJson(
        Map<String, dynamic>.from(rawContent),
      );
    } else if (rawContent is String) {
      parsedContent = rawContent;
    }

    return OakAnswerModel(
      type: type,
      content: parsedContent,
      distractor: json['distractor'] as bool?,
      order: (json['order'] as num?)?.toInt(),
      matchOption: json['matchOption'] is Map
          ? OakAnswerContentModel.fromJson(
              Map<String, dynamic>.from(json['matchOption']),
            )
          : null,
      correctChoice: json['correctChoice'] is Map
          ? OakAnswerContentModel.fromJson(
              Map<String, dynamic>.from(json['correctChoice']),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'content': content is OakImageModel
          ? (content as OakImageModel).toJson()
          : content,
      'distractor': distractor,
      'order': order,
      'matchOption': matchOption?.toJson(),
      'correctChoice': correctChoice?.toJson(),
    };
  }

  bool get isCorrect => distractor == false;

  bool get isImage => content is OakImageModel;

  bool get isText => content is String;

  String? get textContent => content is String ? content as String : null;

  OakImageModel? get imageContent =>
      content is OakImageModel ? content as OakImageModel : null;
}
