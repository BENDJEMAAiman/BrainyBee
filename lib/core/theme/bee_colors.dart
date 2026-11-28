import 'package:flutter/material.dart';

// The team's palette. We reuse its constants so that a color the team already
// defines exists in only ONE place. We never edit this file.
import 'package:mobile_app_project/core/theme/app_color.dart';

/// The colors of the tasks features (hub, habits, studies, timer).
///
/// - A color the team already has is taken from [AppColors].
/// - A color the team does not have yet is defined here. When we merge with the
///   team, those few can be moved into AppColors in one commit, and this file
///   can then be deleted.
class BeeColors {
  BeeColors._();

  // ===========================================================================
  // THE BEE THEME. Use these names in every screen we restyle.
  // ===========================================================================

  // From the team's AppColors (single source of truth) ------------------------
  static const Color skyBackground = AppColors.authBackground; // #DDF4FF
  static const Color fieldBackground = AppColors.textFieldBackground; // #F7F7F7
  static const Color fieldBorder = AppColors.textFieldBorder; // #E5E5E5
  static const Color ink = AppColors.headingLarge; // #3C3C3C
  static const Color hint = AppColors.textFieldLabel; // #AFAFAF
  static const Color amber = AppColors.amberMain; // #FFB800
  static const Color blue = AppColors.primaryButtonBackground; // #1CB0F6
  static const Color blueShadow = AppColors.primaryButtonShadow; // #1899D6
  static const Color blueSoft = AppColors.authBackground; // #DDF4FF

  // Ours: the team does not have these yet (estimated from the templates) -----
  static const Color pageBackground = Color(0xFFEFF9FF); // page behind the cards
  static const Color inkMuted = Color(0xFF777777); // readable grey for body text

  static const Color amberShadow = Color(0xFFE0A000);
  static const Color amberSoft = Color(0xFFFFF3CC);

  static const Color green = Color(0xFF58CC02);
  static const Color greenShadow = Color(0xFF58A700);
  static const Color greenSoft = Color(0xFFE4F7CF);
  static const Color greenInk = Color(0xFF3B7000); // text on greenSoft

  static const Color orange = Color(0xFFFF9600);
  static const Color orangeSoft = Color(0xFFFFE8CC);
  static const Color red = Color(0xFFFF4B4B);
  static const Color redSoft = Color(0xFFFFE0E0);

  // ===========================================================================
  // OLD NAMES, now pointing at the bee theme. The screens we have not
  // redesigned yet use these, so they already get the new colors. We delete
  // these one by one as each screen is redesigned.
  // ===========================================================================

  // Old palette
  static const Color canyon = orange;
  static const Color buttercream = amber;
  static const Color morningSky = blue;
  static const Color oliveGrove = green;

  // Old soft tints
  static const Color canyonSoft = amberSoft;
  static const Color buttercreamSoft = amberSoft;
  static const Color morningSkySoft = blueSoft;
  static const Color oliveGroveSoft = greenSoft;

  // Old neutrals
  static const Color background = pageBackground;
  static const Color surface = Colors.white;
  static const Color border = fieldBorder;
  static const Color textPrimary = ink;
  static const Color textSecondary = inkMuted;

  // Old roles
  static const Color primary = amber;
  static const Color onPrimary = ink; // dark text: white on yellow is unreadable
  static const Color done = green;
  static const Color onDone = Colors.white;
  static const Color doneText = greenInk;
  static const Color missed = red;
  static const Color missedText = Color(0xFFC62828);
  static const Color studies = blue;
  static const Color highlight = amber;
}