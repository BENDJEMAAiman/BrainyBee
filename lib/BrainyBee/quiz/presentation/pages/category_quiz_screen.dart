
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_cubit.dart';
import 'package:mobile_app_project/BrainyBee/quiz/business_logic/oak_quiz_state.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/oak_lesson_model.dart';
import 'package:mobile_app_project/BrainyBee/quiz/model/quiz_session_arguments.dart';
import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'package:mobile_app_project/core/routing/routes.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class CategoryQuizScreen extends StatelessWidget {
  final String subject;

  const CategoryQuizScreen({
    super.key,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.authBackground,
      body: SafeArea(
        child: BlocBuilder<OakQuizCubit, OakQuizState>(
          builder: (context, state) {
            if (state is OakQuizLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (state is OakQuizError) {
              return _buildError(context, state.message);
            }

            if (state is OakQuizLoaded) {
              if (state.lessons.isEmpty) {
                return const Center(
                  child: Text('No lessons available for this subject.'),
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      20.w,
                      25.h,
                      20.w,
                      12.h,
                    ),
                    child: Text(
                      'Explore topics',
                      style: TextStyle(
                        fontSize: 19.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF292929),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.separated(
                      padding: EdgeInsets.fromLTRB(
                        20.w,
                        0,
                        20.w,
                        20.h,
                      ),
                      itemCount: state.lessons.length,
                      separatorBuilder: (_, _) =>
                          SizedBox(height: 9.h),
                      itemBuilder: (context, index) {
                        final lesson = state.lessons[index];

                        return _buildLessonCard(
                          context,
                          lesson,
                          index,
                        );
                      },
                    ),
                  ),
                ],
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }

  // BrainyBee branding header.
  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 0),
      child: Row(
        children: [
          SvgPicture.asset(
            AppAssets.brainyIcon,
            width: 32.w,
            height: 32.h,
            fit: BoxFit.contain,
          ),
          SizedBox(width: 6.w),
          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: 'Brainy',
                  style: TextStyle(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.amberMain,
                  ),
                ),
                TextSpan(
                  text: 'Bee',
                  style: TextStyle(
                    fontSize: 23.sp,
                    fontWeight: FontWeight.w700,
                    color: AppColors.brainyLogo,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          SvgPicture.asset(
            AppAssets.flameIcon,
            width: 25.w,
            height: 25.h,
            fit: BoxFit.contain,
          ),
        ],
      ),
    );
  }

  // Individual lesson card.
  Widget _buildLessonCard(
    BuildContext context,
    OakLessonModel lesson,
    int index,
  ) {
    final colors = _topicColors[index % _topicColors.length];

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(15.r),
        onTap: () => _showQuizTypeSheet(context, lesson),
        child: Container(
          constraints: BoxConstraints(minHeight: 65.h),
          padding: EdgeInsets.symmetric(
            horizontal: 10.w,
            vertical: 8.h,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: const Color(0xFFE9E9E9),
            ),
            borderRadius: BorderRadius.circular(15.r),
          ),
          child: Row(
            children: [
              Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: colors.background,
                  borderRadius: BorderRadius.circular(11.r),
                ),
                child: Icon(
                  _topicIcon(lesson.lessonTitle),
                  color: colors.foreground,
                  size: 22.sp,
                ),
              ),
              SizedBox(width: 11.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      lesson.lessonTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5.sp,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF303030),
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      '${lesson.totalQuestions} questions',
                      style: TextStyle(
                        fontSize: 11.5.sp,
                        color: const Color(0xFF777777),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              Icon(
                Icons.chevron_right,
                size: 22.sp,
                color: const Color(0xFF555555),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Bottom sheet for choosing Starter or Exit Quiz.
  void _showQuizTypeSheet(
    BuildContext context,
    OakLessonModel lesson,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.fromLTRB(
              20.w,
              12.h,
              20.w,
              24.h,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(28.r),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Drag handle.
                Center(
                  child: Container(
                    width: 42.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: const Color(0xFFD6D0C4),
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                  ),
                ),
                SizedBox(height: 22.h),

                // Subject badge.
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 10.w,
                    vertical: 5.h,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5DC),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    '${_subjectLabel.toUpperCase()} TOPIC',
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF527C39),
                    ),
                  ),
                ),
                SizedBox(height: 12.h),

                // Lesson title.
                Text(
                  lesson.lessonTitle,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w800,
                    height: 1.2,
                    color: const Color(0xFF292929),
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  'Choose a quiz to begin',
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: const Color(0xFF777777),
                  ),
                ),
                SizedBox(height: 18.h),

                _buildQuizOption(
                  title: 'Starter Quiz',
                  subtitle:
                      '${lesson.starterQuiz.length} questions',
                  icon: Icons.play_arrow_rounded,
                  background: const Color(0xFFFFF4C9),
                  iconBackground: const Color(0xFFFFC900),
                  iconColor: const Color(0xFF765600),
                  enabled: lesson.hasStarterQuiz,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _openQuizSession(
                      context,
                      lesson,
                      QuizType.starter,
                    );
                  },
                ),
                SizedBox(height: 10.h),

                _buildQuizOption(
                  title: 'Exit Quiz',
                  subtitle: '${lesson.exitQuiz.length} questions',
                  icon: Icons.flag_outlined,
                  background: const Color(0xFFF5F5F1),
                  iconBackground: const Color(0xFFDDF2F8),
                  iconColor: const Color(0xFF43899B),
                  enabled: lesson.hasExitQuiz,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _openQuizSession(
                      context,
                      lesson,
                      QuizType.exit,
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildQuizOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color background,
    required Color iconBackground,
    required Color iconColor,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    return Opacity(
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(13.r),
        child: InkWell(
          onTap: enabled ? onTap : null,
          borderRadius: BorderRadius.circular(13.r),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 10.w,
              vertical: 9.h,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: const Color(0xFFECE8DC),
              ),
              borderRadius: BorderRadius.circular(13.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 35.w,
                  height: 35.w,
                  decoration: BoxDecoration(
                    color: iconBackground,
                    borderRadius: BorderRadius.circular(9.r),
                  ),
                  child: Icon(
                    icon,
                    color: iconColor,
                    size: 21.sp,
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF303030),
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: const Color(0xFF777777),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: 20.sp,
                  color: const Color(0xFF777777),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 48,
              color: Colors.red,
            ),
            SizedBox(height: 16.h),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                context.read<OakQuizCubit>().loadLessons(
                  keyStage: 'ks1',
                  subject: subject,
                );
              },
              child: const Text('Try Again'),
            ),
          ],
        ),
      ),
    );
  }

  String get _subjectLabel {
    const labels = {
      'maths': 'Math',
      'physical-education': 'Sport',
      'english': 'English',
      'science': 'Science',
      'computing': 'Computing',
      'history': 'History',
      'design-technology': 'Design & Technology',
      'cooking-nutrition': 'Cooking & Nutrition',
    };

    return labels[subject] ??
        subject.replaceAll('-', ' ');
  }

  IconData _topicIcon(String title) {
    final value = title.toLowerCase();

    if (value.contains('fish') || value.contains('amphibian')) {
      return Icons.water_drop_outlined;
    }
    if (value.contains('animal') || value.contains('living')) {
      return Icons.pets_outlined;
    }
    if (value.contains('cycle') || value.contains('change')) {
      return Icons.autorenew;
    }
    if (value.contains('grow') || value.contains('plant')) {
      return Icons.eco_outlined;
    }
    if (value.contains('food') || value.contains('eat')) {
      return Icons.restaurant_outlined;
    }
    if (value.contains('flower')) {
      return Icons.local_florist_outlined;
    }
    if (value.contains('chain')) {
      return Icons.link;
    }
    if (value.contains('body') || value.contains('parts')) {
      return Icons.accessibility_new;
    }

    return Icons.menu_book_outlined;
  }

  void _openQuizSession(
    BuildContext context,
    OakLessonModel lesson,
    QuizType quizType,
  ) {
    context.push(
      Routes.quizSession,
      extra: QuizSessionArguments(
        lesson: lesson,
        quizType: quizType,
        subject: subject,
      ),
    );
  }

  static const List<_TopicColors> _topicColors = [
    _TopicColors(
      background: Color(0xFFE2F5F7),
      foreground: Color(0xFF4B9AA5),
    ),
    _TopicColors(
      background: Color(0xFFFCE9EF),
      foreground: Color(0xFFC36D89),
    ),
    _TopicColors(
      background: Color(0xFFF0E9FA),
      foreground: Color(0xFF9272B5),
    ),
    _TopicColors(
      background: Color(0xFFEAF5DF),
      foreground: Color(0xFF729A4C),
    ),
    _TopicColors(
      background: Color(0xFFFFF3CF),
      foreground: Color(0xFFB99736),
    ),
    _TopicColors(
      background: Color(0xFFFCE8EE),
      foreground: Color(0xFFCB718C),
    ),
    _TopicColors(
      background: Color(0xFFE3F4F8),
      foreground: Color(0xFF5B9BAB),
    ),
    _TopicColors(
      background: Color(0xFFF0E9FA),
      foreground: Color(0xFF9272B5),
    ),
  ];
}

class _TopicColors {
  final Color background;
  final Color foreground;

  const _TopicColors({
    required this.background,
    required this.foreground,
  });
}
