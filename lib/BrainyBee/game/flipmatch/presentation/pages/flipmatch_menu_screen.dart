
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/model/flipmatch_config.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/difficulty_card.dart';
import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/game_header.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class MenuScreen extends StatelessWidget {
  final ValueChanged<GameConfig> onDifficultySelected;

  const MenuScreen({
    super.key,
    required this.onDifficultySelected,
  });

  static const Map<Difficulty, GameConfig> _gameConfigs = {
    Difficulty.easy: GameConfig(
      gridSize: 3,
      pairs: 4,
      name: 'Easy',
    ),
    Difficulty.medium: GameConfig(
      gridSize: 4,
      pairs: 8,
      name: 'Medium',
    ),
    Difficulty.hard: GameConfig(
      gridSize: 5,
      pairs: 12,
      name: 'Hard',
    ),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 20.h,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const GameHeader(),

              SizedBox(height: 30.h),

              Text(
                l10n.chooseDifficulty,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.headingLarge,
                ),
              ),

              SizedBox(height: 8.h),

              Text(
                l10n.flipMatchDescription,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: AppColors.headingMedium,
                ),
              ),

              SizedBox(height: 22.h),

              ...Difficulty.values.map((difficulty) {
                final config = _gameConfigs[difficulty]!;

                return Padding(
                  padding: EdgeInsets.only(bottom: 14.h),
                  child: DifficultyCard(
                    difficulty: difficulty,
                    config: config,
                    onTap: () => onDifficultySelected(config),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
