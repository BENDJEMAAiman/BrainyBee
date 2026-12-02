
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileStatistics extends StatelessWidget {
  const ProfileStatistics({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          const Expanded(
            child: _StatisticItem(
              value: '2+ hours',
              label: 'Total Learning',
            ),
          ),

          _buildDivider(),

          const Expanded(
            child: _StatisticItem(
              value: '20',
              label: 'Achievements',
            ),
          ),

          _buildDivider(),

          const Expanded(
            child: _StatisticItem(
              value: '2',
              label: 'Language',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(
      height: 32.h,
      width: 1.w,
      color: const Color(0xFFE5E0D5),
    );
  }
}

class _StatisticItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatisticItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Nunito',
            fontSize: 15.sp,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF303030),
          ),
        ),

        SizedBox(height: 2.h),

        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontFamily: 'Inter',
            fontSize: 9.sp,
            fontWeight: FontWeight.w400,
            color: const Color(0xFF999999),
          ),
        ),
      ],
    );
  }
}
