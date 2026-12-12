
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/quiz_header.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/quiz_daily_progress.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/daily_word_flashcard.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/explore_topics.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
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
                // Quiz header
                const QuizHeader(),

                SizedBox(height: 16.h),

                //i will add it back when i fix progress award system 
                // Today's progress
                //const QuizDailyProgress(),

                SizedBox(height: 12.h),
                
                //i'll comment it just for sprint1 presentation
                // Daily word flashcard
                //const DailyWordFlashcard(),

                SizedBox(height: 12.h),

                // Explore topics
                const ExploreTopics(),

                

                // Earned stickers
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}

