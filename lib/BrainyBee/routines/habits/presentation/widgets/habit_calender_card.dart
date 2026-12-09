import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_progress.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habits_design.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class HabitCalendarCard extends StatelessWidget {
  const HabitCalendarCard({
    super.key,
    required this.habits,
    required this.visibleMonth,
    required this.selectedDay,
    required this.today,
    required this.canGoBack,
    required this.canGoForward,
    required this.onPreviousWeek,
    required this.onNextWeek,
    required this.onTitleTap,
    required this.onDaySelected,
  });

  final List<Habit> habits;
  final DateTime visibleMonth;
  final DateTime selectedDay;
  final DateTime today;

  final bool canGoBack;
  final bool canGoForward;

  final VoidCallback onPreviousWeek;
  final VoidCallback onNextWeek;
  final VoidCallback onTitleTap;
  final ValueChanged<DateTime> onDaySelected;

  DateTime _weekStart(DateTime date) {
    return date.subtract(Duration(days: date.weekday % 7));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();
    final isRtl = Bidi.isRtlLanguage(localeName);

    // Index 0 = Sunday ... 6 = Saturday.
    final weekdays = [
      l10n.dayLetterSun,
      l10n.dayLetterMon,
      l10n.dayLetterTue,
      l10n.dayLetterWed,
      l10n.dayLetterThu,
      l10n.dayLetterFri,
      l10n.dayLetterSat,
    ];

    // The arrows point the other way in right-to-left.
    final previousIcon =
        isRtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded;
    final nextIcon =
        isRtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded;

    final start = _weekStart(selectedDay);
    final selected = Habit.dateOnly(selectedDay);
    final todayOnly = Habit.dateOnly(today);

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
      decoration: BoxDecoration(
        color: HabitsDesign.cardBackground,
        borderRadius: BorderRadius.circular(HabitsDesign.cardRadius),
      ),
      child: Column(
        children: [
          // Month header
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: const BoxDecoration(
                  color: HabitsDesign.blueLight,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.calendar_month_rounded,
                  color: HabitsDesign.blue,
                  size: 21,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: InkWell(
                  onTap: onTitleTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          DateFormat.yMMMM(localeName).format(visibleMonth),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: HabitsDesign.text,
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 19,
                        color: HabitsDesign.text,
                      ),
                    ],
                  ),
                ),
              ),

              _CalendarArrow(
                icon: previousIcon,
                enabled: canGoBack,
                onTap: onPreviousWeek,
              ),

              _CalendarArrow(
                icon: nextIcon,
                enabled: canGoForward,
                onTap: onNextWeek,
              ),
            ],
          ),

          const SizedBox(height: 8),

          // Weekday labels
          Row(
            children: [
              const SizedBox(width: 22),
              for (final weekday in weekdays)
                Expanded(
                  child: Center(
                    child: Text(
                      weekday,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: HabitsDesign.secondaryText,
                      ),
                    ),
                  ),
                ),
              const SizedBox(width: 22),
            ],
          ),

          const SizedBox(height: 2),

          // Seven days
          Row(
            children: [
              _CalendarArrow(
                icon: previousIcon,
                enabled: canGoBack,
                onTap: onPreviousWeek,
                small: true,
              ),

              for (var i = 0; i < 7; i++)
                Expanded(
                  child: _DayCircle(
                    day: start.add(Duration(days: i)),
                    selected: selected,
                    today: todayOnly,
                    progress: HabitProgress.forDay(
                      habits,
                      start.add(Duration(days: i)),
                    ),
                    onTap: onDaySelected,
                  ),
                ),

              _CalendarArrow(
                icon: nextIcon,
                enabled: canGoForward,
                onTap: onNextWeek,
                small: true,
              ),
            ],
          ),

          const SizedBox(height: 9),

          // Legend
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _LegendItem(
                color: HabitsDesign.greenLight,
                label: l10n.habitsLegendAllDone,
              ),
              const SizedBox(width: 13),
              _LegendItem(
                color: HabitsDesign.yellowLight,
                label: l10n.habitsLegendSomeDone,
              ),
              const SizedBox(width: 13),
              _LegendItem(
                color: Colors.white,
                borderColor: HabitsDesign.blue,
                label: l10n.habitsLegendToday,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CalendarArrow extends StatelessWidget {
  const _CalendarArrow({
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.small = false,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool small;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: small ? 22 : 28,
      height: small ? 30 : 34,
      child: IconButton(
        onPressed: enabled ? onTap : null,
        padding: EdgeInsets.zero,
        visualDensity: VisualDensity.compact,
        icon: Icon(
          icon,
          size: small ? 17 : 22,
          color: enabled
              ? HabitsDesign.text
              : const Color(0xFFD9DDE0),
        ),
      ),
    );
  }
}

class _DayCircle extends StatelessWidget {
  const _DayCircle({
    required this.day,
    required this.selected,
    required this.today,
    required this.progress,
    required this.onTap,
  });

  final DateTime day;
  final DateTime selected;
  final DateTime today;
  final DayProgress progress;
  final ValueChanged<DateTime> onTap;

  @override
  Widget build(BuildContext context) {
    final date = Habit.dateOnly(day);

    final isSelected = date == selected;
    final isToday = date == today;
    final isFuture = date.isAfter(today);

    final allDone = progress.total > 0 &&
        progress.done == progress.total;

    final someDone = progress.done > 0 && !allDone;

    Color background = Colors.transparent;
    Color foreground = HabitsDesign.text;

    if (isSelected) {
      background = HabitsDesign.yellow;
    } else if (allDone) {
      background = HabitsDesign.greenLight;
    } else if (someDone) {
      background = HabitsDesign.yellowLight;
    }

    if (isFuture) {
      foreground = HabitsDesign.secondaryText;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 1),
      child: AspectRatio(
        aspectRatio: 1,
        child: GestureDetector(
          onTap: isFuture ? null : () => onTap(date),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: background,
              border: Border.all(
                color: isToday ? HabitsDesign.blue : Colors.transparent,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                '${date.day}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: isSelected || allDone
                      ? FontWeight.w800
                      : FontWeight.w600,
                  color: foreground,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.color,
    required this.label,
    this.borderColor,
  });

  final Color color;
  final Color? borderColor;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: borderColor == null
                ? null
                : Border.all(color: borderColor!, width: 1.5),
          ),
        ),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 9,
            color: HabitsDesign.secondaryText,
          ),
        ),
      ],
    );
  }
}