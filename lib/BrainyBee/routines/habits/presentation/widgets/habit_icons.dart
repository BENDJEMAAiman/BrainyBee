
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class HabitIconStyle {
  const HabitIconStyle({
    required this.icon,
    required this.background,
    this.foreground = AppColors.headingLarge,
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
    background: AppColors.textFieldBackground,
    foreground: AppColors.headingLarge,
  );

  static const Map<String, HabitIconStyle> _styles = {
    'default': HabitIconStyle(
      icon: Icons.check_circle_outline_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.headingLarge,
    ),
    'water': HabitIconStyle(
      icon: Icons.water_drop_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'sleep': HabitIconStyle(
      icon: Icons.bedtime_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.brainyLogo,
    ),
    'exercise': HabitIconStyle(
      icon: Icons.fitness_center_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'read': HabitIconStyle(
      icon: Icons.menu_book_rounded,
      background: AppColors.buttonPrimary,
      foreground: AppColors.brainyLogo,
    ),
    'teeth': HabitIconStyle(
      icon: Icons.clean_hands_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'meditate': HabitIconStyle(
      icon: Icons.self_improvement_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.brainyLogo,
    ),
    'walk': HabitIconStyle(
      icon: Icons.directions_walk_rounded,
      background: AppColors.buttonPrimary,
      foreground: AppColors.brainyLogo,
    ),
    'food': HabitIconStyle(
      icon: Icons.restaurant_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.headingLarge,
    ),
    'health': HabitIconStyle(
      icon: Icons.favorite_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'study': HabitIconStyle(
      icon: Icons.school_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'work': HabitIconStyle(
      icon: Icons.work_rounded,
      background: AppColors.buttonPrimary,
      foreground: AppColors.brainyLogo,
    ),
    'music': HabitIconStyle(
      icon: Icons.music_note_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.headingLarge,
    ),
    'journal': HabitIconStyle(
      icon: Icons.edit_note_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'phone': HabitIconStyle(
      icon: Icons.phone_android_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.brainyLogo,
    ),
    'money': HabitIconStyle(
      icon: Icons.savings_rounded,
      background: AppColors.buttonPrimary,
      foreground: AppColors.brainyLogo,
    ),
    'clean': HabitIconStyle(
      icon: Icons.cleaning_services_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'plant': HabitIconStyle(
      icon: Icons.local_florist_rounded,
      background: AppColors.textFieldBackground,
      foreground: AppColors.brainyLogo,
    ),
    'language': HabitIconStyle(
      icon: Icons.translate_rounded,
      background: AppColors.authBackground,
      foreground: AppColors.primaryButtonBackground,
    ),
    'sun': HabitIconStyle(
      icon: Icons.wb_sunny_rounded,
      background: AppColors.buttonPrimary,
      foreground: AppColors.brainyLogo,
    ),
  };

  static List<String> get keys => _styles.keys.toList();

  static HabitIconStyle styleFor(String key) {
    return _styles[key] ?? _fallback;
  }

  static String normalizeKey(String? key) {
    if (key == null || !_styles.containsKey(key)) {
      return defaultKey;
    }

    return key;
  }
}
