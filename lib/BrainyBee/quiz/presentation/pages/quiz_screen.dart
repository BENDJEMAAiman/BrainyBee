
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/quiz_header.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/quiz_daily_progress.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/daily_word_flashcard.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/explore_topics.dart';
import 'package:mobile_app_project/BrainyBee/quiz/presentation/widgets/earned_stickers.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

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

                // Today's progress
                const QuizDailyProgress(),

                SizedBox(height: 12.h),

                // Daily word flashcard
                const DailyWordFlashcard(),

                SizedBox(height: 12.h),

                // Explore topics
                const ExploreTopics(),

                SizedBox(height: 12.h),

                // Earned stickers
                const EarnedStickers(),

                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

