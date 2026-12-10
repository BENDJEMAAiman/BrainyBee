
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:mobile_app_project/core/routing/routes.dart';

class _TopicData {
  final String title;
  final String subject;
  final IconData icon;
  final Color iconColor;

  const _TopicData({
    required this.title,
    required this.subject,
    required this.icon,
    required this.iconColor,
  });
}

class ExploreTopics extends StatelessWidget {
  const ExploreTopics({super.key});

  static const List<_TopicData> _topics = [
    _TopicData(
      title: 'Math',
      subject: 'maths',
      icon: Icons.calculate,
      iconColor: Color(0xFF13B5F4),
    ),
    _TopicData(
      title: 'Science',
      subject: 'science',
      icon: Icons.science,
      iconColor: Color(0xFFDA83F8),
    ),
    _TopicData(
      title: 'Sport',
      subject: 'physical-education',
      icon: Icons.fitness_center,
      iconColor: Color(0xFF00C9B0),
    ),
    _TopicData(
      title: 'English',
      subject: 'english',
      icon: Icons.menu_book,
      iconColor: Color(0xFF1689F8),
    ),
    _TopicData(
      title: 'Computing',
      subject: 'computing',
      icon: Icons.computer,
      iconColor: Color(0xFF8B80F9),
    ),
    _TopicData(
      title: 'History',
      subject: 'history',
      icon: Icons.history_edu,
      iconColor: Color(0xFFE6A23C),
    ),
    _TopicData(
      title: 'Design & Technology',
      subject: 'design-technology',
      icon: Icons.design_services,
      iconColor: Color(0xFFEC779A),
    ),
    _TopicData(
      title: 'Cooking & Nutrition',
      subject: 'cooking-nutrition',
      icon: Icons.restaurant_menu,
      iconColor: Color(0xFF65B96E),
    ),
  ];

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
          Text(
            'Explore Topics',
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 14.sp,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF4A4A4A),
            ),
          ),

          SizedBox(height: 14.h),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _topics.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10.w,
              mainAxisSpacing: 10.h,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final topic = _topics[index];

              return _TopicItem(
                title: topic.title,
                icon: topic.icon,
                iconColor: topic.iconColor,
                onTap: () => _openCategory(
                  context,
                  topic.subject,
                ),
              );
            },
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
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _TopicItem({
    required this.title,
    required this.icon,
    required this.iconColor,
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
          mainAxisAlignment: MainAxisAlignment.center,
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
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'Nunito',
                fontSize: 11.sp,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF555555),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
