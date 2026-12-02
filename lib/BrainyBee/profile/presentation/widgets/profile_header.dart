
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'profile_user_info.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 250.h,
      width: double.infinity,
      child: Stack(
        children: [
          // Blue curved background
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SvgPicture.asset(
              AppAssets.profileBackground,
              width: double.infinity,
              height: 250.h,
              fit: BoxFit.fill,
            ),
          ),

          // User information
          Positioned(
            left: 30.w,
            right: 30.w,
            bottom: 85.h,
            child: const ProfileUserInfo(),
          ),
        ],
      ),
    );
  }
}
