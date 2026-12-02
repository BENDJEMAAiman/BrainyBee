
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/core/theme/app_text_styles.dart';

class TodayProgressCard extends StatelessWidget {
  final String beeAsset;

  const TodayProgressCard({
    super.key,
    required this.beeAsset,
  });

  @override
  Widget build(BuildContext context) {
    final List<String> days = [
      'Fr', 'Sa', 'Su', 'Mo', 'Tu', 'We', 'Th'
    ];

    final List<bool> completedDays = [
      true, true, true, true, true, false, false
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: 19.w,
        vertical: 19.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: const Color(0xFFE5E5E5),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Card title
          Text(
            "Today's progress",
            style: AppTextStyles.headingLarge,
          ),

          SizedBox(height: 12.h),

          // Bee illustration
          Center(
            child: SvgPicture.asset(
              beeAsset,
              width: 85.w,
              height: 85.h,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(height: 14.h),

          // Weekly progress
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(days.length, (index) {

              final bool isCompleted = completedDays[index];
              final bool isToday = index == 3;

              return Column(
                children: [

                  // Day name
                  Text(
                    days[index],
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: isCompleted
                          ? (isToday
                              ? AppColors.brainyRed
                              : AppColors.amberMain)
                          : const Color(0xFFBDBDBD),
                    ),
                  ),

                  SizedBox(height: 8.h),

                  // Completion indicator
                  Container(
                    width: 34.w,
                    height: 34.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isCompleted
                          ? (isToday
                              ? AppColors.brainyRed
                              : const Color(0xFFFFD43B))
                          : const Color(0xFFE5E5E5),
                    ),
                    child: isCompleted
                        ? Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 23.sp,
                            weight: 3,
                          )
                        : null,
                  ),
                ],
              );
            }),
          ),

          SizedBox(height: 19.h),

          // Footer message
          Center(
            child: Text(
              "Practice each day so your streak won't reset",
              textAlign: TextAlign.center,
              style: AppTextStyles.headingMedium.copyWith(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
