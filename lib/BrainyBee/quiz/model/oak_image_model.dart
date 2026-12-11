
class OakImageModel {
  final String? url;
  final int? width;
  final int? height;
  final String? alt;
  final String? text;

  const OakImageModel({
    this.url,
    this.width,
    this.height,
    this.alt,
    this.text,
  });

  factory OakImageModel.fromJson(Map<String, dynamic> json) {
    return OakImageModel(
      url: json['url'] as String?,
      width: (json['width'] as num?)?.toInt(),
      height: (json['height'] as num?)?.toInt(),
      alt: json['alt'] as String?,
      text: json['text'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'width': width,
      'height': height,
      'alt': alt,
      'text': text,
    };
  }
}
