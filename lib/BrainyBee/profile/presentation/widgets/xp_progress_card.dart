
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'daily_goal_progress.dart';
import 'weekly_xp_chart.dart';

class XpProgressCard extends StatelessWidget {
  const XpProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 14.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFFE0E0E0),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Card title and edit goal
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'XP Progress',
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 17.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4A4A4A),
                ),
              ),

              GestureDetector(
                onTap: () {
                  // TODO: Navigate to edit daily goal
                },
                child: Text(
                  'EDIT GOAL',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                    color: const Color(0xFF1CB0F6),
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 12.h),

          // Daily goal
          const DailyGoalProgress(),

          SizedBox(height: 17.h),

          // Weekly chart
          const WeeklyXpChart(),
        ],
      ),
    );
  }
}
