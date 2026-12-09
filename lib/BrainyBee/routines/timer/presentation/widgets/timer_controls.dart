import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/timer_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/timer_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class TimerControls extends StatelessWidget {
  const TimerControls({
    super.key,
    required this.status,
    required this.onStart,
    required this.onPause,
    required this.onResume,
    required this.onReset,
  });

  final TimerStatus status;
  final VoidCallback onStart;
  final VoidCallback onPause;
  final VoidCallback onResume;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    switch (status) {
      case TimerStatus.idle:
        return _PrimaryButton(
          label: l10n.timerStartFocus,
          icon: Icons.play_arrow_rounded,
          onPressed: onStart,
        );

      case TimerStatus.running:
        return Row(
          children: [
            Expanded(
              child: _SecondaryButton(
                label: l10n.timerReset,
                onPressed: onReset,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _PrimaryButton(
                label: l10n.timerPause,
                icon: Icons.pause_rounded,
                onPressed: onPause,
              ),
            ),
          ],
        );

      case TimerStatus.paused:
        return Row(
          children: [
            Expanded(
              child: _SecondaryButton(
                label: l10n.timerReset,
                onPressed: onReset,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: _PrimaryButton(
                label: l10n.timerResume,
                icon: Icons.play_arrow_rounded,
                onPressed: onResume,
              ),
            ),
          ],
        );

      case TimerStatus.finished:
        return const SizedBox.shrink();
    }
  }
}

class TimerFinishedPanel extends StatelessWidget {
  const TimerFinishedPanel({
    super.key,
    required this.snapshot,
    required this.hasHomework,
    required this.onMarkHomeworkDone,
    required this.onStartBreak,
    required this.onStartAnother,
    required this.onFinish,
  });

  final TimerSnapshot snapshot;
  final bool hasHomework;

  final VoidCallback onMarkHomeworkDone;
  final VoidCallback onStartBreak;
  final VoidCallback onStartAnother;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final afterFocus = snapshot.phase == TimerPhase.focus;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: TimerDesign.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 54,
              height: 54,
              decoration: const BoxDecoration(
                color: TimerDesign.greenSoft,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_rounded,
                size: 30,
                color: TimerDesign.green,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            afterFocus ? l10n.timerSessionCompleteTitle : l10n.timerBreakOver,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              color: TimerDesign.text,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            afterFocus
                ? l10n.timerFocusedFor(snapshot.totalMinutes)
                : l10n.timerReadyAnotherRound,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: TimerDesign.secondary,
            ),
          ),

          const SizedBox(height: 18),

          if (afterFocus) ...[
            if (hasHomework) ...[
              _PrimaryButton(
                label: l10n.timerMarkHomeworkDone,
                icon: Icons.check_circle_outline_rounded,
                onPressed: onMarkHomeworkDone,
              ),
              const SizedBox(height: 9),
              _SecondaryButton(
                label: l10n.timerStartBreak(TimerPresets.breakMinutes),
                onPressed: onStartBreak,
              ),
            ] else
              _PrimaryButton(
                label: l10n.timerStartBreak(TimerPresets.breakMinutes),
                icon: Icons.free_breakfast_outlined,
                onPressed: onStartBreak,
              ),
          ] else
            _PrimaryButton(
              label: l10n.timerStartAnother,
              icon: Icons.play_arrow_rounded,
              onPressed: onStartAnother,
            ),

          const SizedBox(height: 6),

          TextButton(
            onPressed: onFinish,
            child: Text(
              l10n.timerFinish,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: TimerDesign.secondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: TimerDesign.yellow,
          foregroundColor: TimerDesign.text,
          elevation: 0,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 19),
              const SizedBox(width: 6),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: TimerDesign.text,
          side: const BorderSide(color: TimerDesign.border),
          shape: const StadiumBorder(),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}