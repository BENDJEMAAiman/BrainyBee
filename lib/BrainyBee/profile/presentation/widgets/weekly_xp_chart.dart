
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WeeklyXpChart extends StatelessWidget {
  final List<double> weeklyXp;

  const WeeklyXpChart({
    super.key,
    this.weeklyXp = const [0, 0, 0, 0, 0, 0, 13],
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 155.h,
      child: CustomPaint(
        painter: _WeeklyXpPainter(
          weeklyXp: weeklyXp,
        ),
      ),
    );
  }
}

class _WeeklyXpPainter extends CustomPainter {
  final List<double> weeklyXp;

  _WeeklyXpPainter({
    required this.weeklyXp,
  });

  final List<String> days = [
    'M', 'Tu', 'W', 'Th', 'F', 'Sa', 'Su'
  ];

  @override
  void paint(Canvas canvas, Size size) {
    const leftSpace = 25.0;
    const rightSpace = 12.0;
    const topSpace = 8.0;
    const bottomSpace = 25.0;

    final chartWidth = size.width - leftSpace - rightSpace;
    final chartHeight = size.height - topSpace - bottomSpace;

    final gridPaint = Paint()
      ..color = const Color(0xFFE7E7E7)
      ..strokeWidth = 1;

    final linePaint = Paint()
      ..color = const Color(0xFFFFC400)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final pointPaint = Paint()
      ..color = const Color(0xFFFFB800)
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final textStyle = TextStyle(
      color: const Color(0xFFBDBDBD),
      fontSize: 11.sp,
      fontFamily: 'Inter',
    );

    final yellowTextStyle = TextStyle(
      color: const Color(0xFFFFB800),
      fontSize: 11.sp,
      fontFamily: 'Inter',
    );

    // Horizontal grid lines and XP labels
    for (int i = 0; i <= 4; i++) {
      final value = 20 - (i * 5);
      final y = topSpace + (chartHeight / 4) * i;

      canvas.drawLine(
        Offset(leftSpace, y),
        Offset(size.width - rightSpace, y),
        gridPaint,
      );

      final textPainter = TextPainter(
        text: TextSpan(
          text: '$value',
          style: i == 0 ? yellowTextStyle : textStyle,
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,
        Offset(0, y - textPainter.height / 2),
      );
    }

    // XP points
    final points = <Offset>[];

    for (int i = 0; i < weeklyXp.length; i++) {
      final x = leftSpace +
          (chartWidth / (weeklyXp.length - 1)) * i;

      final normalizedXp = weeklyXp[i].clamp(0.0, 20.0);

      final y = topSpace +
          chartHeight -
          (normalizedXp / 20) * chartHeight;

      points.add(Offset(x, y));
    }

    if (points.isNotEmpty) {
      // Yellow line path
      final path = Path();

      path.moveTo(points.first.dx, points.first.dy);

      for (int i = 1; i < points.length; i++) {
        path.lineTo(points[i].dx, points[i].dy);
      }

      // Light yellow area below the line
      final fillPath = Path()
        ..moveTo(points.first.dx, topSpace + chartHeight)
        ..lineTo(points.first.dx, points.first.dy);

      for (int i = 1; i < points.length; i++) {
        fillPath.lineTo(points[i].dx, points[i].dy);
      }

      fillPath
        ..lineTo(points.last.dx, topSpace + chartHeight)
        ..close();

      final fillPaint = Paint()
        ..color = const Color(0xFFFFC400).withValues(alpha: 0.10)
        ..style = PaintingStyle.fill;

      // Draw filled area FIRST
      canvas.drawPath(fillPath, fillPaint);

      // Draw yellow line AFTER the filled area
      canvas.drawPath(path, linePaint);

      // Circular points
      for (final point in points) {
        canvas.drawCircle(point, 3.2, pointPaint);
        canvas.drawCircle(point, 2.2, whitePaint);
      }
    }

    // Weekday labels
    for (int i = 0; i < days.length && i < points.length; i++) {
      final textPainter = TextPainter(
        text: TextSpan(
          text: days[i],
          style: textStyle,
        ),
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      textPainter.paint(
        canvas,
        Offset(
          points[i].dx - textPainter.width / 2,
          size.height - textPainter.height,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WeeklyXpPainter oldDelegate) {
    return oldDelegate.weeklyXp != weeklyXp;
  }
}
