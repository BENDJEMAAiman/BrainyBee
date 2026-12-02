
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EarnedStickers extends StatelessWidget {
  const EarnedStickers({super.key});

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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Earned Stickers This Week',
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF4A4A4A),
                ),
              ),

              Text(
                '3 NEW',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF1CB0F6),
                ),
              ),
            ],
          ),

          SizedBox(height: 14.h),

          Row(
            children: const [
              Expanded(
                child: _StickerItem(
                  emoji: '🔥',
                  title: 'Wildfire',
                  subtitle: 'Unlocked',
                  backgroundColor: Color(0xFFFF4B4B),
                ),
              ),

              SizedBox(width: 8),

              Expanded(
                child: _StickerItem(
                  emoji: '🥇',
                  title: 'Star Reader',
                  subtitle: 'Unlocked',
                  backgroundColor: Color(0xFF13A9F5),
                ),
              ),

              SizedBox(width: 8),

              Expanded(
                child: _StickerItem(
                  emoji: '🏆',
                  title: 'Wise',
                  subtitle: 'Unlocked',
                  backgroundColor: Color(0xFFDF4848),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StickerItem extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color backgroundColor;

  const _StickerItem({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 85.h,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(7.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            emoji,
            style: TextStyle(fontSize: 25.sp),
          ),

          SizedBox(height: 5.h),

          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Nunito',
              fontSize: 9.sp,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),

          Text(
            subtitle,
            style: TextStyle(
              fontFamily: 'Inter',
              fontSize: 8.sp,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

