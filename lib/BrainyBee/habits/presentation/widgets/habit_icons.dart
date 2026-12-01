
import 'package:flutter/material.dart';

import 'package:mobile_app_project/core/theme/app_colors.dart';

class HabitIconStyle {
  const HabitIconStyle({
    required this.icon,
    required this.background,
    this.foreground = AppColors.textPrimary,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
}

class HabitIcons {
  HabitIcons._();

  static const String defaultKey = 'default';

  static const HabitIconStyle _fallback = HabitIconStyle(
    icon: Icons.check_circle_outline_rounded,
    background: AppColors.buttercreamSoft,
    foreground: AppColors.canyon,
  );

  static const Map<String, HabitIconStyle> _styles = {
    'default': HabitIconStyle(
      icon: Icons.check_circle_outline_rounded,
      background: AppColors.canyonSoft,
      foreground: AppColors.canyon,
    ),
    'water': HabitIconStyle(
      icon: Icons.water_drop_rounded,
      background: AppColors.morningSkySoft,
      foreground: AppColors.morningSky,
    ),
    'sleep': HabitIconStyle(
      icon: Icons.bedtime_rounded,
      background: AppColors.oliveGroveSoft,
      foreground: AppColors.oliveGrove,
    ),
    'exercise': HabitIconStyle(
      icon: Icons.fitness_center_rounded,
      background: AppColors.canyonSoft,
      foreground: AppColors.canyon,
    ),
    'read': HabitIconStyle(
      icon: Icons.menu_book_rounded,
      background: AppColors.buttercreamSoft,
      foreground: AppColors.canyon,
    ),
    'teeth': HabitIconStyle(
      icon: Icons.clean_hands_rounded,
      background: AppColors.morningSkySoft,
      foreground: AppColors.morningSky,
    ),
    'meditate': HabitIconStyle(
      icon: Icons.self_improvement_rounded,
      background: AppColors.oliveGroveSoft,
      foreground: AppColors.oliveGrove,
    ),
    'walk': HabitIconStyle(
      icon: Icons.directions_walk_rounded,
      background: AppColors.buttercreamSoft,
      foreground: AppColors.canyon,
    ),
    'food': HabitIconStyle(
      icon: Icons.restaurant_rounded,
      background: AppColors.canyonSoft,
      foreground: AppColors.canyon,
    ),
    'health': HabitIconStyle(
      icon: Icons.favorite_rounded,
      background: AppColors.oliveGroveSoft,
      foreground: AppColors.oliveGrove,
    ),
    'study': HabitIconStyle(
      icon: Icons.school_rounded,
      background: AppColors.morningSkySoft,
      foreground: AppColors.morningSky,
    ),
    'work': HabitIconStyle(
      icon: Icons.work_rounded,
      background: AppColors.buttercreamSoft,
      foreground: AppColors.canyon,
    ),
    'music': HabitIconStyle(
      icon: Icons.music_note_rounded,
      background: AppColors.canyonSoft,
      foreground: AppColors.canyon,
    ),
    'journal': HabitIconStyle(
      icon: Icons.edit_note_rounded,
      background: AppColors.morningSkySoft,
      foreground: AppColors.morningSky,
    ),
    'phone': HabitIconStyle(
      icon: Icons.phone_android_rounded,
      background: AppColors.oliveGroveSoft,
      foreground: AppColors.oliveGrove,
    ),
    'money': HabitIconStyle(
      icon: Icons.savings_rounded,
      background: AppColors.buttercreamSoft,
      foreground: AppColors.canyon,
    ),
    'clean': HabitIconStyle(
      icon: Icons.cleaning_services_rounded,
      background: AppColors.morningSkySoft,
      foreground: AppColors.morningSky,
    ),
    'plant': HabitIconStyle(
      icon: Icons.local_florist_rounded,
      background: AppColors.oliveGroveSoft,
      foreground: AppColors.oliveGrove,
    ),
    'language': HabitIconStyle(
      icon: Icons.translate_rounded,
      background: AppColors.canyonSoft,
      foreground: AppColors.canyon,
    ),
    'sun': HabitIconStyle(
      icon: Icons.wb_sunny_rounded,
      background: AppColors.buttercreamSoft,
      foreground: AppColors.canyon,
    ),
  };

  static List<String> get keys => _styles.keys.toList();

  static HabitIconStyle styleFor(String key) =>
      _styles[key] ?? _fallback;

  static String normalizeKey(String? key) {
    if (key == null || !_styles.containsKey(key)) {
      return defaultKey;
    }
    return key;
  }
}
