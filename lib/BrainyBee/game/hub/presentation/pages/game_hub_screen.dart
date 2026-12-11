
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/BrainyBee/game/flipmatch/presentation/widgets/game_header.dart';
import 'package:mobile_app_project/core/routing/routes.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class GamesHubScreen extends StatelessWidget {
  const GamesHubScreen({super.key});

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
                l10n.myGames,
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3C3C3C),
                ),
              ),

              SizedBox(height: 8.h),

              Text(
                l10n.gamesSubtitle,
                style: TextStyle(
                  fontSize: 13.sp,
                  color: const Color(0xFF3C3C3C),
                ),
              ),

              SizedBox(height: 25.h),

              _GameOptionCard(
                title: l10n.flipMatch,
                category: l10n.memoryCategory,
                icon: Icons.psychology_alt,
                iconColor: const Color(0xFF875200),
                categoryColor: const Color(0xFF48C900),
                onTap: () => context.push(Routes.flipMatch),
              ),

              SizedBox(height: 14.h),

              _GameOptionCard(
                title: 'Sudoku',
                category: l10n.logicCategory,
                icon: Icons.grid_on,
                iconColor: const Color(0xFF875200),
                categoryColor: const Color(0xFF45B8F5),
                onTap: () => context.push(Routes.sudoku),
              ),

              SizedBox(height: 14.h),

              _GameOptionCard(
                title: l10n.gameHistory,
                category: l10n.resultsCategory,
                icon: Icons.history,
                iconColor: const Color(0xFF875200),
                categoryColor: const Color(0xFFFFA000),
                onTap: () => context.push(Routes.gameHistory),
              ),

              SizedBox(height: 16.h),

              const _DailyBrainGoal(),
            ],
          ),
        ),
      ),
    );
  }
}

class _GameOptionCard extends StatelessWidget {
  final String title;
  final String category;
  final IconData icon;
  final Color iconColor;
  final Color categoryColor;
  final VoidCallback onTap;

  const _GameOptionCard({
    required this.title,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.categoryColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22.r),
      child: Container(
        height: 100.h,
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF4F6FB),
          borderRadius: BorderRadius.circular(22.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 42.sp,
              color: iconColor,
            ),

            SizedBox(width: 20.w),

            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF245B35),
                ),
              ),
            ),

            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 13.w,
                vertical: 6.h,
              ),
              decoration: BoxDecoration(
                color: categoryColor,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF174020),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DailyBrainGoal extends StatelessWidget {
  const _DailyBrainGoal();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Container(
      height: 70.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF48C900),
        borderRadius: BorderRadius.circular(18.r),
      ),
      child: Row(
        children: [
          Icon(
            Icons.emoji_events,
            size: 38.sp,
            color: const Color(0xFFFFA91F),
          ),

          SizedBox(width: 12.w),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.dailyBrainGoal,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF245B35),
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  l10n.dailyBrainGoalDescription,
                  style: TextStyle(
                    fontSize: 10.sp,
                    color: const Color(0xFF245B35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
