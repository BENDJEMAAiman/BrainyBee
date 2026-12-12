
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mobile_app_project/BrainyBee/home/presentation/widgets/home_header.dart';
import 'package:mobile_app_project/BrainyBee/home/presentation/widgets/today_progress_card.dart';
import 'package:mobile_app_project/BrainyBee/home/presentation/widgets/space_words_flashcard.dart';
import 'package:mobile_app_project/BrainyBee/home/presentation/widgets/daily_adventure_path.dart';

import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authBackground,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 23.w,
              vertical: 16.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Home header
                const HomeHeader(),

                SizedBox(height: 24.h),

                // Today's progress
                TodayProgressCard(
                  beeAsset: AppAssets.beeAsset,
                ),

                SizedBox(height: 18.h),

                // Space words flashcard
                //SpaceWordsFlashcard(
                  //onPressed: () {
                    // Flashcard navigation will be added later.
                 // },
                //),

                SizedBox(height: 18.h),

                // Daily adventure path
                const DailyAdventurePath(),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
