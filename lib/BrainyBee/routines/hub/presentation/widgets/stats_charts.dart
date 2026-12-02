
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

// ---------------------------------------------------------------------------
// Vertical bars
// ---------------------------------------------------------------------------

class BarChartItem {
  const BarChartItem({
    required this.label,
    required this.value,
    required this.valueLabel,
    this.highlight = false,
  });

  final String label;
  final double value;
  final String valueLabel;
  final bool highlight;
}

class StatsBarChart extends StatelessWidget {
  const StatsBarChart({
    super.key,
    required this.items,
    required this.maxValue,
    required this.barColor,
    this.barHeight = 90,
  });

  final List<BarChartItem> items;
  final double maxValue;
  final Color barColor;
  final double barHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final item in items)
          Expanded(
            child: _Bar(
              item: item,
              fraction: maxValue <= 0
                  ? 0
                  : (item.value / maxValue).clamp(0.0, 1.0),
              color: barColor,
              height: barHeight,
            ),
          ),
      ],
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.item,
    required this.fraction,
    required this.color,
    required this.height,
  });

  final BarChartItem item;
  final double fraction;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${item.label}: ${item.valueLabel}',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              item.valueLabel,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: AppColors.textFieldLabel,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: height,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(9),
                child: Container(
                  color: AppColors.textFieldBorder,
                  alignment: Alignment.bottomCenter,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: fraction),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    builder: (context, value, _) {
                      return FractionallySizedBox(
                        widthFactor: 1,
                        heightFactor: value,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: color,
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(9),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            const SizedBox(height: 7),
            Text(
              item.label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: item.highlight
                    ? FontWeight.w900
                    : FontWeight.w600,
                color: item.highlight
                    ? AppColors.primaryButtonBackground
                    : AppColors.textFieldLabel,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Horizontal bars
// ---------------------------------------------------------------------------

class RateBarItem {
  const RateBarItem({
    required this.label,
    required this.fraction,
    required this.valueLabel,
  });

  final String label;
  final double fraction;
  final String valueLabel;
}

class StatsRateBars extends StatelessWidget {
  const StatsRateBars({
    super.key,
    required this.items,
    required this.barColor,
  });

  final List<RateBarItem> items;
  final Color barColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          Semantics(
            label: '${items[i].label}: ${items[i].valueLabel}',
            excludeSemantics: true,
            child: Row(
              children: [
                Expanded(
                  flex: 5,
                  child: Text(
                    items[i].label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.headingLarge,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 6,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(
                        end: items[i].fraction.clamp(0.0, 1.0),
                      ),
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeOut,
                      builder: (context, value, _) {
                        return LinearProgressIndicator(
                          value: value,
                          minHeight: 9,
                          backgroundColor: AppColors.textFieldBorder,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            barColor,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                SizedBox(
                  width: 40,
                  child: Text(
                    items[i].valueLabel,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      color: AppColors.headingLarge,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (i < items.length - 1) const SizedBox(height: 12),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Donut
// ---------------------------------------------------------------------------

class DonutSegment {
  const DonutSegment({
    required this.label,
    required this.value,
    required this.color,
  });

  final String label;
  final int value;
  final Color color;
}

class StatsDonut extends StatelessWidget {
  const StatsDonut({
    super.key,
    required this.segments,
    required this.centerValue,
    required this.centerLabel,
  });

  final List<DonutSegment> segments;
  final String centerValue;
  final String centerLabel;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeOutCubic,
            builder: (context, progress, child) {
              return CustomPaint(
                painter: _DonutPainter(
                  segments: segments,
                  progress: progress,
                ),
                child: child,
              );
            },
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    centerValue,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      color: AppColors.headingLarge,
                    ),
                  ),
                  Text(
                    centerLabel,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textFieldLabel,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            children: [
              for (var i = 0; i < segments.length; i++) ...[
                _LegendRow(segment: segments[i]),
                if (i < segments.length - 1)
                  const SizedBox(height: 12),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _LegendRow extends StatelessWidget {
  const _LegendRow({required this.segment});

  final DonutSegment segment;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${segment.label}: ${segment.value}',
      excludeSemantics: true,
      child: Row(
        children: [
          Container(
            width: 11,
            height: 11,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: segment.color,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              segment.label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.textFieldLabel,
              ),
            ),
          ),
          Text(
            '${segment.value}',
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w900,
              color: AppColors.headingLarge,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Donut painter
// ---------------------------------------------------------------------------

class _DonutPainter extends CustomPainter {
  _DonutPainter({
    required this.segments,
    required this.progress,
  });

  final List<DonutSegment> segments;
  final double progress;

  static const double _strokeWidth = 18;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - _strokeWidth) / 2;
    final rect = Rect.fromCircle(
      center: center,
      radius: radius,
    );

    final track = Paint()
      ..color = AppColors.textFieldBorder
      ..style = PaintingStyle.stroke
      ..strokeWidth = _strokeWidth;

    canvas.drawCircle(center, radius, track);

    final total = segments.fold<int>(
      0,
      (sum, segment) => sum + segment.value,
    );

    if (total <= 0) return;

    final visible = segments.where((segment) => segment.value > 0).length;
    final gap = visible > 1 ? 0.07 : 0.0;

    var start = -math.pi / 2;

    for (final segment in segments) {
      if (segment.value <= 0) continue;

      final sweep = segment.value / total * 2 * math.pi;
      final drawn = (sweep - gap).clamp(0.0, sweep) * progress;

      final paint = Paint()
        ..color = segment.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = _strokeWidth;

      canvas.drawArc(
        rect,
        start + gap / 2,
        drawn,
        false,
        paint,
      );

      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _DonutPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.segments != segments;
  }
}

