
import 'package:flutter/material.dart';

import 'package:mobile_app_project/BrainyBee/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habit_progress.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

const List<String> _monthNames = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

// Sunday first. DateTime.weekday is Monday = 1 ... Sunday = 7.
const List<String> _weekdayNames = [
  'Sun',
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
];

/// The month calendar: one circle per day, colored by habit completion.
/// Tapping a day selects it.
///
/// It owns no data and no selection. It draws what it receives and reports
/// taps; the screen keeps the visible month and selected day.
class HabitCalendarCard extends StatelessWidget {
  const HabitCalendarCard({
    super.key,
    required this.habits,
    required this.visibleMonth,
    required this.selectedDay,
    required this.today,
    required this.canGoBack,
    required this.canGoForward,
    required this.onPreviousMonth,
    required this.onNextMonth,
    required this.onTitleTap,
    required this.onDaySelected,
  });

  final List<Habit> habits;

  /// The first day of the month being shown.
  final DateTime visibleMonth;
  final DateTime selectedDay;
  final DateTime today;

  final bool canGoBack;
  final bool canGoForward;
  final VoidCallback onPreviousMonth;
  final VoidCallback onNextMonth;

  /// The user tapped the month title.
  final VoidCallback onTitleTap;

  /// The user tapped a day that can be selected.
  final void Function(DateTime day) onDaySelected;

  @override
  Widget build(BuildContext context) {
    final todayOnly = Habit.dateOnly(today);
    final selectedOnly = Habit.dateOnly(selectedDay);
    final first = DateTime(visibleMonth.year, visibleMonth.month, 1);
    final daysInMonth =
        DateTime(visibleMonth.year, visibleMonth.month + 1, 0).day;

    // Sunday-first grid: empty cells before the first day.
    final leadingBlanks = first.weekday % 7;
    final weekCount = (leadingBlanks + daysInMonth + 6) ~/ 7;

    final weeks = <Widget>[];

    for (var week = 0; week < weekCount; week++) {
      final cells = <Widget>[];

      for (var column = 0; column < 7; column++) {
        final number = week * 7 + column - leadingBlanks + 1;

        if (number < 1 || number > daysInMonth) {
          cells.add(
            const Expanded(
              child: AspectRatio(
                aspectRatio: 1,
                child: SizedBox(),
              ),
            ),
          );
          continue;
        }

        final day = DateTime(visibleMonth.year, visibleMonth.month, number);
        final progress = HabitProgress.forDay(habits, day);

        final allDone =
            progress.total > 0 && progress.done == progress.total;
        final someDone = progress.done > 0 && !allDone;
        final enabled = !day.isAfter(todayOnly);

        cells.add(
          Expanded(
            child: _DayCell(
              number: number,
              isSelected: day == selectedOnly,
              isToday: day == todayOnly,
              enabled: enabled,
              allDone: allDone,
              someDone: someDone,
              semanticsLabel:
                  '$number ${_monthNames[day.month - 1]}'
                  '${day == todayOnly ? ', today' : ''}'
                  '${allDone ? ', all habits done' : ''}',
              onTap: () => onDaySelected(day),
            ),
          ),
        );
      }

      weeks.add(Row(children: cells));
    }

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Month title and navigation arrows.
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.background,
                  ),
                  child: Icon(
                    Icons.calendar_month_rounded,
                    size: 22,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InkWell(
                    onTap: onTitleTap,
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              '${_monthNames[visibleMonth.month - 1]} '
                              '${visibleMonth.year}',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.expand_more_rounded,
                            size: 22,
                            color: AppColors.textSecondary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                _ArrowButton(
                  icon: Icons.chevron_left_rounded,
                  tooltip: 'Previous month',
                  onPressed: canGoBack ? onPreviousMonth : null,
                ),
                _ArrowButton(
                  icon: Icons.chevron_right_rounded,
                  tooltip: 'Next month',
                  onPressed: canGoForward ? onNextMonth : null,
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Weekday names.
            Row(
              children: [
                for (final name in _weekdayNames)
                  Expanded(
                    child: Center(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),

            // Calendar days.
            ...weeks,
            const SizedBox(height: 8),

            // Calendar legend.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(
                  color: AppColors.done,
                  label: 'All done',
                ),
                const SizedBox(width: 16),
                _LegendDot(
                  color: AppColors.buttercreamSoft,
                  label: 'Some done',
                ),
                const SizedBox(width: 16),
                _LegendDot(
                  color: Colors.transparent,
                  ringColor: AppColors.primary,
                  label: 'Today',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A round previous/next month button.
class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon, size: 26),
      color: AppColors.textPrimary,
      disabledColor: AppColors.border,
      visualDensity: VisualDensity.compact,
    );
  }
}

/// One day of the month, drawn as a circle.
class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.number,
    required this.isSelected,
    required this.isToday,
    required this.enabled,
    required this.allDone,
    required this.someDone,
    required this.semanticsLabel,
    required this.onTap,
  });

  final int number;
  final bool isSelected;
  final bool isToday;
  final bool enabled;
  final bool allDone;
  final bool someDone;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color background;
    final Color textColor;
    final FontWeight weight;

    if (isSelected) {
      background = AppColors.buttercream;
      textColor = AppColors.textPrimary;
      weight = FontWeight.w800;
    } else if (!enabled) {
      background = Colors.transparent;
      textColor = AppColors.textSecondary;
      weight = FontWeight.w500;
    } else if (allDone) {
      background = AppColors.done;
      textColor = AppColors.doneText;
      weight = FontWeight.w800;
    } else if (someDone) {
      background = AppColors.buttercreamSoft;
      textColor = AppColors.textPrimary;
      weight = FontWeight.w700;
    } else {
      background = Colors.transparent;
      textColor = AppColors.textPrimary;
      weight = FontWeight.w600;
    }

    return Padding(
      padding: const EdgeInsets.all(3),
      child: AspectRatio(
        aspectRatio: 1,
        child: Semantics(
          button: enabled,
          selected: isSelected,
          label: semanticsLabel,
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: enabled ? onTap : null,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: background,
                border: Border.all(
                  color: isToday ? AppColors.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: Text(
                '$number',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: weight,
                  color: textColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({
    required this.color,
    required this.label,
    this.ringColor,
  });

  final Color color;
  final String label;
  final Color? ringColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color,
            border: ringColor == null
                ? null
                : Border.all(color: ringColor!, width: 2),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
