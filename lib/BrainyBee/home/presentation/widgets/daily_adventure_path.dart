
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/core/theme/app_text_styles.dart';

class DailyAdventurePath extends StatelessWidget {
  const DailyAdventurePath({super.key});

  @override
  Widget build(BuildContext context) {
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

          // Title and step indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Flexible(
                child: Text(
                  'Daily Adventure Path',
                  style: AppTextStyles.headingLarge,
                ),
              ),

              SizedBox(width: 8.w),

              Text(
                'STEP 2 OF 4',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryButtonBackground,
                ),
              ),
            ],
          ),

          SizedBox(height: 8.h),

          // Subtitle
          Text(
            "4 milestones to earn today's golden star",
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF858585),
            ),
          ),

          SizedBox(height: 24.h),

          // Milestones
          _buildMilestone(
            title: 'Morning Words',
            description: 'Sound out 5 short vowel words',
            isCompleted: true,
          ),

          SizedBox(height: 18.h),

          _buildMilestone(
            title: 'Space Explorer',
            description: 'Discover 3 new space words',
            isCompleted: false,
          ),

          SizedBox(height: 18.h),

          _buildMilestone(
            title: 'Brain Challenge',
            description: 'Complete a daily brain game',
            isCompleted: false,
          ),

          SizedBox(height: 18.h),

          _buildMilestone(
            title: 'Golden Star',
            description: "Finish today's learning adventure",
            isCompleted: false,
          ),
        ],
      ),
    );
  }

  Widget _buildMilestone({
    required String title,
    required String description,
    required bool isCompleted,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [

        // Star badge
        Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.amberMain,
              width: 3,
            ),
          ),
          child: Center(
            child: Container(
              width: 34.w,
              height: 34.h,
              decoration: const BoxDecoration(
                color: Color(0xFF58CC02),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.star_rounded,
                color: Colors.white,
                size: 23.sp,
              ),
            ),
          ),
        ),

        SizedBox(width: 18.w),

        // Milestone information
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 14.w,
              vertical: 12.h,
            ),
            decoration: BoxDecoration(
              color: isCompleted
                  ? const Color(0xFF58CC02)
                  : const Color(0xFFF7F7F7),
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: isCompleted
                        ? const Color(0xFF3C3C3C)
                        : const Color(0xFF858585),
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w600,
                    color: isCompleted
                        ? const Color(0xFF3C3C3C)
                        : const Color(0xFF858585),
                    decoration: isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
