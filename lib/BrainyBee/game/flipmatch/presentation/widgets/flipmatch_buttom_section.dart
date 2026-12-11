
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class GameBottomSection extends StatelessWidget {
  final VoidCallback onPause;
  final int points;

  const GameBottomSection({
    super.key,
    required this.onPause,
    this.points = 0,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14.r),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.stars_rounded,
                  color: AppColors.amberMain,
                  size: 24.sp,
                ),
                SizedBox(width: 8.w),
                Text(
                  l10n.points(points),
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.headingLarge,
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(width: 12.w),
        ElevatedButton.icon(
          onPressed: onPause,
          icon: const Icon(Icons.pause_rounded),
          label: Text(l10n.pause),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.amberMain,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(
              horizontal: 18.w,
              vertical: 14.h,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14.r),
            ),
          ),
        ),
      ],
    );
  }
}
