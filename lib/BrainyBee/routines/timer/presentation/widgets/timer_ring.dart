import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/timer_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/timer_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class TimerRing extends StatelessWidget {
  const TimerRing({
    super.key,
    required this.snapshot,
  });

  final TimerSnapshot snapshot;

  String _label(AppLocalizations l10n) {
    switch (snapshot.status) {
      case TimerStatus.idle:
        return snapshot.phase == TimerPhase.focus
            ? l10n.timerReadyToFocus
            : l10n.timerReadyForBreak;

      case TimerStatus.running:
        return snapshot.phase == TimerPhase.focus
            ? l10n.timerFocus
            : l10n.timerBreak;

      case TimerStatus.paused:
        return l10n.timerPaused;

      case TimerStatus.finished:
        return snapshot.phase == TimerPhase.focus
            ? l10n.timerSessionComplete
            : l10n.timerBreakOver;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isFocus = snapshot.phase == TimerPhase.focus;

    final progressColor =
        isFocus ? TimerDesign.yellow : TimerDesign.blue;

    final trackColor =
        isFocus ? TimerDesign.yellowSoft : TimerDesign.blueSoft;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 205,
          maxHeight: 205,
        ),
        child: AspectRatio(
          aspectRatio: 1,
          child: Semantics(
            label: l10n.timerTimeLeft(snapshot.clockText, _label(l10n)),
            child: ExcludeSemantics(
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  end: snapshot.remainingFraction,
                ),
                duration: const Duration(milliseconds: 400),
                curve: Curves.easeOut,
                builder: (context, value, child) {
                  return CustomPaint(
                    painter: _RingPainter(
                      progress: value,
                      progressColor: progressColor,
                      trackColor: trackColor,
                      strokeWidth: 14,
                    ),
                    child: child,
                  );
                },
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        snapshot.clockText,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                          color: TimerDesign.text,
                          fontFeatures: [
                            FontFeature.tabularFigures(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _label(l10n),
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: TimerDesign.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter({
    required this.progress,
    required this.progressColor,
    required this.trackColor,
    required this.strokeWidth,
  });

  final double progress;
  final Color progressColor;
  final Color trackColor;
  final double strokeWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = (size.shortestSide - strokeWidth) / 2;

    final track = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, track);

    if (progress <= 0) return;

    final arc = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.progressColor != progressColor ||
        oldDelegate.trackColor != trackColor ||
        oldDelegate.strokeWidth != strokeWidth;
  }
}