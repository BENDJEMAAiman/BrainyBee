
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mobile_app_project/core/constants/app_assets.dart';

class DailyGoalProgress extends StatelessWidget {
  final int currentXp;
  final int goalXp;

  const DailyGoalProgress({
    super.key,
    this.currentXp = 13,
    this.goalXp = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Treasure illustration
        SvgPicture.asset(
          AppAssets.tresor,
          width: 56.w,
          height: 56.w,
          fit: BoxFit.contain,
        ),

        SizedBox(width: 10.w),

        // Goal information
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Daily Goal',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: const Color(0xFF777777),
                ),
              ),

              SizedBox(height: 12.h),

              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20.r),
                      child: LinearProgressIndicator(
                        value: goalXp > 0
                            ? (currentXp / goalXp).clamp(0.0, 1.0)
                            : 0,
                        minHeight: 9.h,
                        backgroundColor: const Color(0xFFE5E5E5),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFFFC400),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(width: 9.w),

                  Text(
                    '$currentXp/$goalXp XP',
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFFAAAAAA),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
