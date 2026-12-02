import 'package:material_ui/material_ui.dart';

class SubjectColors {
  SubjectColors._();

  static const List<Color> _palette = [
    Color(0xFFFFE6C7),
    Color(0xFFC8FFC0),
    Color(0xFFA9E9FA),
    Color(0xFFE8D9FF),
    Color(0xFFFFD9D7),
  ];

  static Color of(String subject) {
    final name = subject.trim().toLowerCase();

    if (name.isEmpty) {
      return _palette.first;
    }

    var hash = 0;

    for (final unit in name.codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }

    return _palette[hash % _palette.length];
  }
}