
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mobile_app_project/BrainyBee/game/sudoku/model/sudoku_config.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class SudokuMenuScreen extends StatelessWidget {
  final ValueChanged<SudokuConfig> onDifficultySelected;

  const SudokuMenuScreen({
    super.key,
    required this.onDifficultySelected,
  });

  static const Map<Difficulty, SudokuConfig> _gameConfigs = {
    Difficulty.easy: SudokuConfig(
      size: 4,
      boxRows: 2,
      boxCols: 2,
      clues: 9,
      name: 'Easy',
      color: Color(0xFF22C46B),
    ),
    Difficulty.medium: SudokuConfig(
      size: 6,
      boxRows: 2,
      boxCols: 3,
      clues: 18,
      name: 'Medium',
      color: Color(0xFFFFA000),
    ),
    Difficulty.hard: SudokuConfig(
      size: 9,
      boxRows: 3,
      boxCols: 3,
      clues: 35,
      name: 'Hard',
      color: Color(0xFFE85D5D),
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
              Text(
                'Sudoku',
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.headingLarge,
                ),
              ),

              SizedBox(height: 12.h),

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
                l10n.sudokuMenuDescription,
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
                  child: _SudokuDifficultyCard(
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

class _SudokuDifficultyCard extends StatelessWidget {
  final SudokuConfig config;
  final VoidCallback onTap;

  const _SudokuDifficultyCard({
    required this.config,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    String difficultyName;

    switch (config.name.toLowerCase()) {
      case 'easy':
        difficultyName = l10n.difficultyEasy;
        break;
      case 'medium':
        difficultyName = l10n.difficultyMedium;
        break;
      case 'hard':
        difficultyName = l10n.difficultyHard;
        break;
      default:
        difficultyName = config.name;
    }

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 18.h,
        ),
        decoration: BoxDecoration(
          color: const Color(0xFFF3F6FF),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.w,
              decoration: BoxDecoration(
                color: config.color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: Icon(
                Icons.grid_on_rounded,
                color: config.color,
                size: 27.sp,
              ),
            ),

            SizedBox(width: 16.w),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    difficultyName,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.headingLarge,
                    ),
                  ),

                  SizedBox(height: 5.h),

                  Text(
                    l10n.gridSize(config.size),
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.headingMedium,
                    ),
                  ),
                ],
              ),
            ),

            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 17.sp,
              color: config.color,
            ),
          ],
        ),
      ),
    );
  }
}
