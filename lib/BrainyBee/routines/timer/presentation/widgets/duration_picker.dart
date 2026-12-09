import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/timer_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/presentation/widgets/timer_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

String formatMinutes(AppLocalizations l10n, int minutes) {
  if (minutes < 60) return l10n.timerMinutes(minutes);

  final hours = minutes ~/ 60;
  final rest = minutes % 60;

  return rest == 0
      ? l10n.timerHours(hours)
      : l10n.timerHoursMinutes(hours, rest);
}

class DurationPicker extends StatelessWidget {
  const DurationPicker({
    super.key,
    required this.minutes,
    required this.onChanged,
  });

  final int minutes;
  final ValueChanged<int> onChanged;

  Future<void> _openCustom(BuildContext context) async {
    final result = await showCustomDurationSheet(
      context,
      initialMinutes: minutes,
    );

    if (result != null) {
      onChanged(result);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isCustom = !TimerPresets.focusMinutes.contains(minutes);

    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final preset in TimerPresets.focusMinutes)
          _DurationChip(
            label: l10n.timerMinutes(preset),
            selected: preset == minutes,
            onTap: () => onChanged(preset),
          ),

        _DurationChip(
          label: isCustom ? formatMinutes(l10n, minutes) : l10n.timerCustom,
          icon: Icons.tune_rounded,
          selected: isCustom,
          onTap: () => _openCustom(context),
        ),
      ],
    );
  }
}

class _DurationChip extends StatelessWidget {
  const _DurationChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 9,
          ),
          decoration: BoxDecoration(
            color: selected
                ? TimerDesign.yellow
                : TimerDesign.chip,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(
                  icon,
                  size: 14,
                  color: TimerDesign.text,
                ),
                const SizedBox(width: 5),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: selected
                      ? FontWeight.w800
                      : FontWeight.w600,
                  color: TimerDesign.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<int?> showCustomDurationSheet(
  BuildContext context, {
  required int initialMinutes,
}) {
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: TimerDesign.card,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(24),
      ),
    ),
    builder: (_) => _CustomDurationSheet(
      initialMinutes: initialMinutes,
    ),
  );
}

class _CustomDurationSheet extends StatefulWidget {
  const _CustomDurationSheet({
    required this.initialMinutes,
  });

  final int initialMinutes;

  @override
  State<_CustomDurationSheet> createState() =>
      _CustomDurationSheetState();
}

class _CustomDurationSheetState extends State<_CustomDurationSheet> {
  late int _minutes;

  bool get _canDecrease =>
      _minutes > TimerPresets.minCustomMinutes;

  bool get _canIncrease =>
      _minutes < TimerPresets.maxCustomMinutes;

  @override
  void initState() {
    super.initState();

    _minutes = widget.initialMinutes.clamp(
      TimerPresets.minCustomMinutes,
      TimerPresets.maxCustomMinutes,
    );
  }

  void _change(int delta) {
    setState(() {
      _minutes = (_minutes + delta).clamp(
        TimerPresets.minCustomMinutes,
        TimerPresets.maxCustomMinutes,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: TimerDesign.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            const SizedBox(height: 18),

            Text(
              l10n.timerCustomDuration,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: TimerDesign.text,
              ),
            ),

            const SizedBox(height: 22),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _StepButton(
                  icon: Icons.remove_rounded,
                  enabled: _canDecrease,
                  onTap: () => _change(
                    -TimerPresets.customStepMinutes,
                  ),
                ),

                SizedBox(
                  width: 145,
                  child: Text(
                    formatMinutes(l10n, _minutes),
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: TimerDesign.text,
                    ),
                  ),
                ),

                _StepButton(
                  icon: Icons.add_rounded,
                  enabled: _canIncrease,
                  onTap: () => _change(
                    TimerPresets.customStepMinutes,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(_minutes);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: TimerDesign.yellow,
                  foregroundColor: TimerDesign.text,
                  elevation: 0,
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  l10n.timerSetDuration,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: enabled
              ? TimerDesign.yellowSoft
              : TimerDesign.chip,
        ),
        child: Icon(
          icon,
          size: 25,
          color: enabled
              ? TimerDesign.text
              : TimerDesign.secondary,
        ),
      ),
    );
  }
}