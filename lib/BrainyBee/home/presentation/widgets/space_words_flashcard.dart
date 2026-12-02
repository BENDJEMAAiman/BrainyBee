
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';
import 'package:mobile_app_project/core/theme/app_text_styles.dart';

class SpaceWordsFlashcard extends StatelessWidget {
  final VoidCallback onPressed;

  const SpaceWordsFlashcard({
    super.key,
    required this.onPressed,
  });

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

          // Title and duration
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Text(
                'Space Words Flashcard',
                style: AppTextStyles.headingLarge,
              ),

              Text(
                '3 MINS',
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
            'Galaxy & Orbit discovery',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF858585),
            ),
          ),

          SizedBox(height: 20.h),

          // Play button
          Container(
            width: double.infinity,
            height: 50.h,
            decoration: BoxDecoration(
              color: const Color(0xFF58CC02),
              borderRadius: BorderRadius.circular(16.r),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF46A302),
                  offset: Offset(0, 4.h),
                  blurRadius: 0,
                ),
              ],
            ),

            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(16.r),
                child: Center(
                  child: Text(
                    'PLAY FLASHCARD',
                    style: AppTextStyles.buttonPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
