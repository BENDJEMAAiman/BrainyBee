
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_stats.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/widgets/stats_charts.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

const List<String> _weekdayLetters = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

class HubStatsCard extends StatelessWidget {
  const HubStatsCard({super.key, required this.stats});

  final HubStats stats;

  @override
  Widget build(BuildContext context) {
    final habits = stats.habits;
    final homework = stats.homework;

    return Material(
      color: AppColors.buttonPrimary,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.textFieldBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (habits != null) _HabitsSection(stats: habits),

            if (habits != null && homework != null)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Divider(height: 1, color: AppColors.textFieldBorder),
              ),

            if (homework != null) _HomeworkSection(stats: homework),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Habits
// ---------------------------------------------------------------------------

class _HabitsSection extends StatelessWidget {
  const _HabitsSection({required this.stats});

  final HabitStats stats;

  static const int _maxRates = 5;

  @override
  Widget build(BuildContext context) {
    final lastIndex = stats.days.length - 1;
    final dayItems = [
      for (var i = 0; i < stats.days.length; i++)
        BarChartItem(
          label: _weekdayLetters[stats.days[i].date.weekday % 7],
          value: stats.days[i].fraction * 100,
          valueLabel: stats.days[i].total == 0
              ? '–'
              : '${stats.days[i].percent}%',
          highlight: i == lastIndex,
        ),
    ];

    final shownRates = stats.rates.take(_maxRates).toList();
    final hiddenRates = stats.rates.length - shownRates.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(
          icon: Icons.check_circle_rounded,
          text: 'Habits',
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _StatPill(
              label: 'Average',
              value: '${stats.weekPercent}%',
              background: AppColors.authBackground,
            ),
            _StatPill(
              label: 'Best streak',
              value: '${stats.bestStreak}',
              background: AppColors.textFieldBackground,
            ),
            _StatPill(
              label: 'Perfect days',
              value: '${stats.perfectDays}/${stats.daysWithHabits}',
              background: AppColors.authBackground,
            ),
          ],
        ),
        const SizedBox(height: 20),
        const _ChartTitle('Daily completion'),
        const SizedBox(height: 12),
        StatsBarChart(
          items: dayItems,
          maxValue: 100,
          barColor: AppColors.primaryButtonBackground,
        ),
        if (shownRates.isNotEmpty) ...[
          const SizedBox(height: 22),
          const _ChartTitle('By habit'),
          const SizedBox(height: 12),
          StatsRateBars(
            barColor: AppColors.primaryButtonBackground,
            items: [
              for (final rate in shownRates)
                RateBarItem(
                  label: rate.name,
                  fraction: rate.percent / 100,
                  valueLabel: '${rate.percent}%',
                ),
            ],
          ),
          if (hiddenRates > 0)
            Padding(
              padding: const EdgeInsets.only(top: 9),
              child: Text(
                hiddenRates == 1
                    ? '+1 more habit'
                    : '+$hiddenRates more habits',
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textFieldLabel,
                ),
              ),
            ),
        ],
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Homework
// ---------------------------------------------------------------------------

class _HomeworkSection extends StatelessWidget {
  const _HomeworkSection({required this.stats});

  final HomeworkStats stats;

  @override
  Widget build(BuildContext context) {
    final maxCount = stats.donePerDay.fold<int>(
      0,
      (biggest, day) => day.count > biggest ? day.count : biggest,
    );
    final lastIndex = stats.donePerDay.length - 1;

    final dayItems = [
      for (var i = 0; i < stats.donePerDay.length; i++)
        BarChartItem(
          label: _weekdayLetters[stats.donePerDay[i].date.weekday % 7],
          value: stats.donePerDay[i].count.toDouble(),
          valueLabel: '${stats.donePerDay[i].count}',
          highlight: i == lastIndex,
        ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionTitle(
          icon: Icons.menu_book_rounded,
          text: 'Homework',
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _StatPill(
              label: 'On time',
              value: stats.onTimePercent == null
                  ? '–'
                  : '${stats.onTimePercent}%',
              background: AppColors.authBackground,
            ),
            _StatPill(
              label: 'Done',
              value: '${stats.doneLast7Days}',
              background: AppColors.authBackground,
            ),
            _StatPill(
              label: 'Late now',
              value: '${stats.lateNow}',
              background: stats.lateNow > 0
                  ? AppColors.brainyRed.withValues(alpha: 0.12)
                  : AppColors.textFieldBackground,
              valueColor: stats.lateNow > 0
                  ? AppColors.brainyRed
                  : AppColors.headingLarge,
            ),
          ],
        ),
        const SizedBox(height: 20),
        const _ChartTitle('Done per day'),
        const SizedBox(height: 12),
        StatsBarChart(
          items: dayItems,
          maxValue: maxCount < 3 ? 3 : maxCount.toDouble(),
          barColor: AppColors.primaryButtonBackground,
        ),
        const SizedBox(height: 22),
        const _ChartTitle('Status'),
        const SizedBox(height: 12),
        if (stats.total == 0)
          const Text(
            'No recent homework.',
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textFieldLabel,
            ),
          )
        else
          StatsDonut(
            centerValue: '${stats.total}',
            centerLabel: stats.total == 1 ? 'task' : 'tasks',
            segments: [
              DonutSegment(
                label: 'Done',
                value: stats.doneLast7Days,
                color: AppColors.primaryButtonBackground,
              ),
              DonutSegment(
                label: 'To do',
                value: stats.todoCount,
                color: AppColors.authFooterHighlight,
              ),
              DonutSegment(
                label: 'Late',
                value: stats.lateNow,
                color: AppColors.brainyRed,
              ),
            ],
          ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Shared components
// ---------------------------------------------------------------------------

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.icon,
    required this.text,
  });

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.textFieldBackground,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(
            icon,
            size: 19,
            color: AppColors.headingLarge,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          text,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w900,
            color: AppColors.headingLarge,
          ),
        ),
      ],
    );
  }
}

class _ChartTitle extends StatelessWidget {
  const _ChartTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: AppColors.textFieldLabel,
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.background,
    this.valueColor = AppColors.headingLarge,
  });

  final String label;
  final String value;
  final Color background;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '$label: $value',
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 11,
          vertical: 9,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.textFieldLabel,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              value,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w900,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}