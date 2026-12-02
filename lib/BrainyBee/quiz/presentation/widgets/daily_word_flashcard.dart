
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DailyWordFlashcard extends StatelessWidget {
  const DailyWordFlashcard({super.key});

  @override
  Widget build(BuildContext context) {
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
          // Title and card number
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Daily Word Flashcard',
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4A4A4A),
                ),
              ),

              Text(
                'CARD 3 OF 5',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1CB0F6),
                ),
              ),
            ],
          ),

          SizedBox(height: 7.h),

          Text(
            'Space Explorer',
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 10.sp,
              color: const Color(0xFF999999),
            ),
          ),

          SizedBox(height: 12.h),

          // Flashcard illustration
          Container(
            width: double.infinity,
            height: 190.h,
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7FF),
              borderRadius: BorderRadius.circular(3.r),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 3,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Temporary galaxy illustration
                const Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(
                      '🪐 ⭐',
                      style: TextStyle(fontSize: 48),
                    ),
                  ),
                ),

                Text(
                  'GALAXY',
                  style: TextStyle(
                    fontFamily: 'Nunito',
                    fontSize: 17.sp,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFAA6800),
                  ),
                ),

                Text(
                  '/ˈɡæləksi/',
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 9.sp,
                    color: const Color(0xFF777777),
                  ),
                ),

                SizedBox(height: 8.h),

                Text(
                  '“A huge collection of gas, dust, and billions of stars all bound together by gravity!”',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontSize: 9.sp,
                    height: 1.5,
                    color: const Color(0xFF444444),
                  ),
                ),

                SizedBox(height: 5.h),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

