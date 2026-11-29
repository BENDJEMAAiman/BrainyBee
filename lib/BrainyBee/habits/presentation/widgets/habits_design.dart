import 'package:flutter/material.dart';

class HabitsDesign {
  HabitsDesign._();

  // Main page and cards
  static const Color pageBackground = Color(0xFFDDF4FF);
  static const Color cardBackground = Color(0xFFFFFFFF);

  // Main colors
  static const Color yellow = Color(0xFFFFB800);
  static const Color yellowLight = Color(0xFFFFEED7);
  static const Color yellowDark = Color(0xFF875200);

  static const Color blue = Color(0xFF1CB0F6);
  static const Color blueLight = Color(0xFFA9E9FA);

  static const Color green = Color(0xFF22892F);
  static const Color greenLight = Color(0xFFC8FFC0);

  // Text
  static const Color text = Color(0xFF3C3C3C);
  static const Color secondaryText = Color(0xFF747D83);

  // Other
  static const Color divider = Color(0xFFEDEDED);
  static const Color emptyCircle = Color(0xFFFFFFFF);

  static const double cardRadius = 20;
  static const double pageHorizontalPadding = 12;

  static const TextStyle title = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: text,
  );

  static const TextStyle subtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: secondaryText,
  );
}