
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mobile_app_project/core/constants/app_assets.dart';

class QuizDailyProgress extends StatelessWidget {
  final int currentDrops;
  final int goalDrops;

  const QuizDailyProgress({
    super.key,
    this.currentDrops = 13,
    this.goalDrops = 20,
  });

  @override
  Widget build(BuildContext context) {
    final progress = goalDrops > 0
        ? (currentDrops / goalDrops).clamp(0.0, 1.0)
        : 0.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: const Color(0xFFE5E5E5),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Today's progress",
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF4A4A4A),
            ),
          ),

          SizedBox(height: 12.h),

          Row(
            children: [
              SvgPicture.asset(
                AppAssets.beeAsset,
                width: 48.w,
                height: 48.w,
                fit: BoxFit.contain,
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Daily Goal',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 11.sp,
                        color: const Color(0xFF888888),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Row(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(20.r),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8.h,
                              backgroundColor:
                                  const Color(0xFFE5E5E5),
                              valueColor:
                                  const AlwaysStoppedAnimation<Color>(
                                Color(0xFFFFC400),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 7.w),

                        Text(
                          '$currentDrops/$goalDrops drops',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 9.sp,
                            color: const Color(0xFFAAAAAA),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

