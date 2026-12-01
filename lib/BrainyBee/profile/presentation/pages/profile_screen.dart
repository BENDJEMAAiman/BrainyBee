

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../widgets/profile_header.dart';
import '../widgets/profile_statistics.dart';
import '../widgets/xp_progress_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF4EEE1),

      child: SafeArea(
        bottom: false,

        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile header
              const ProfileHeader(),

              SizedBox(height: 8.h),

              // User statistics
              const ProfileStatistics(),

              SizedBox(height: 18.h),

              // XP Progress card
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const XpProgressCard(),
              ),

              SizedBox(height: 25.h),
            ],
          ),
        ),
      ),
    );
  }
}
