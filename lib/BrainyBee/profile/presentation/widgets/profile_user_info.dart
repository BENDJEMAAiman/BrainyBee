
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class ProfileUserInfo extends StatelessWidget {
  const ProfileUserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Profile avatar
        Container(
          width: 62.w,
          height: 62.w,
          decoration: BoxDecoration(
            color: AppColors.amberMain,
            shape: BoxShape.circle,
            border: Border.all(
              color: const Color(0xFF704B00),
              width: 2.w,
            ),
          ),
          child: Center(
            child: Text(
              '🦉',
              style: TextStyle(fontSize: 36.sp),
            ),
          ),
        ),

        SizedBox(width: 10.w),

        // Username and level
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'John Doe',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF263238),
                ),
              ),

              SizedBox(height: 3.h),

              Text(
                'Newbie',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),

        // Edit profile
        GestureDetector(
          onTap: () {
            // TODO: Navigate to edit profile
          },
          child: SvgPicture.asset(
            AppAssets.notePencil,
            width: 25.w,
            height: 25.w,
          ),
        ),
      ],
    );
  }
}
