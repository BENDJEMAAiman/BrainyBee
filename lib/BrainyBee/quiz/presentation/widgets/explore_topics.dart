
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/core/routing/routes.dart';

class ExploreTopics extends StatelessWidget {
  const ExploreTopics({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: const Color(0xFFE5E5E5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Explore Topics',
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4A4A4A),
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          Row(
            children: [
              Expanded(
                child: _TopicItem(
                  title: 'Math',
                  subtitle: '8 Quizzes',
                  icon: Icons.calculate,
                  iconColor: const Color(0xFF13B5F4),
                  progress: 0.45,
                  onTap: () => _openCategory(context, 'maths'),
                ),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: _TopicItem(
                  title: 'Science',
                  subtitle: '12 Quizzes',
                  icon: Icons.headphones,
                  iconColor: const Color(0xFFDA83F8),
                  progress: 1,
                  onTap: () => _openCategory(context, 'science'),
                ),
              ),
            ],
          ),

          SizedBox(height: 10.h),

          Row(
            children: [
              Expanded(
                child: _TopicItem(
                  title: 'Sport',
                  subtitle: '12 Quizzes',
                  icon: Icons.fitness_center,
                  iconColor: const Color(0xFF00C9B0),
                  progress: 1,
                  onTap: () =>
                      _openCategory(context, 'physical-education'),
                ),
              ),

              SizedBox(width: 10.w),

              Expanded(
                child: _TopicItem(
                  title: 'English',
                  subtitle: '12 Quizzes',
                  icon: Icons.public,
                  iconColor: const Color(0xFF1689F8),
                  progress: 0.65,
                  onTap: () => _openCategory(context, 'english'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _openCategory(BuildContext context, String subject) {
    context.push(
      Routes.categoryQuiz,
      extra: subject,
    );
  }
}

class _TopicItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final double progress;
  final VoidCallback onTap;

  const _TopicItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.progress,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14.r),
      child: Container(
        padding: EdgeInsets.all(10.w),
        decoration: BoxDecoration(
          color: const Color(0xFFF7F8FF),
          borderRadius: BorderRadius.circular(14.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34.w,
              height: 34.w,
              decoration: BoxDecoration(
                color: iconColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                icon,
                color: Colors.white,
                size: 21.sp,
              ),
            ),

            SizedBox(height: 8.h),

            Text(
              title,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF555555),
              ),
            ),

            SizedBox(height: 2.h),

            Text(
              subtitle,
              style: TextStyle(
                fontFamily: 'Inter',
                fontSize: 8.sp,
                color: const Color(0xFF999999),
              ),
            ),

            SizedBox(height: 8.h),

            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 4.h,
                backgroundColor: const Color(0xFFDDE7FF),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFFFC400),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
