import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_progress.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_stats.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_summary.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/widgets/daily_quote_card.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/presentation/widgets/hub_design.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_names.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/focus_session_model.dart';
import 'package:mobile_app_project/core/constants/app_assets.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

class HubScreen extends StatelessWidget {
  const HubScreen({
    super.key,
    required this.summary,
    required this.stats,
    required this.sessions,
    required this.now,
    required this.onOpenHabits,
    required this.onOpenStudies,
    required this.onStartFocus,
  });

  final HubSummary summary;
  final HubStats stats;
  final List<FocusSession> sessions;
  final DateTime now;

  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;
  final VoidCallback onStartFocus;

  String _dueLabel(
    Homework homework,
    AppLocalizations l10n,
    String localeName,
  ) {
    final days = homework.daysUntilDue(now);

    if (days < 0) return l10n.hubDaysLate(days.abs());
    if (days == 0) return l10n.hubDueToday;
    if (days == 1) return l10n.hubDueTomorrow;

    final weekday = DateFormat.EEEE(localeName).format(homework.dueDate);
    return l10n.hubDueOnDay(weekday);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final localeName = Localizations.localeOf(context).toString();

    final habits = stats.habits;
    final homeworkStats = stats.homework;

    // Example: "Monday, 7 December" / "الاثنين, 7 ديسمبر"
    final todayText = DateFormat('EEEE, d MMMM', localeName).format(now);

    final today = Homework.dateOnly(now);
    final weekStart = DateTime(today.year, today.month, today.day - 6);

    final recentSessions = sessions.where((session) {
      return !session.date.isBefore(weekStart) && !session.date.isAfter(today);
    }).toList();

    final totalMinutes = recentSessions.fold<int>(
      0,
      (total, session) => total + session.minutes,
    );

    final sessionCount = recentSessions.length;

    final averageMinutes =
        sessionCount == 0 ? 0 : (totalMinutes / sessionCount).round();

    final perfectDays = habits?.perfectDays ?? 0;
    final daysWithHabits = habits?.daysWithHabits ?? 0;

    return Scaffold(
      backgroundColor: HubDesign.page,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(15, 12, 15, 28),
              children: [
                // Today
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.hubToday,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w800,
                              color: HubDesign.text,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            todayText,
                            style: const TextStyle(
                              fontSize: 13,
                              color: HubDesign.secondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: SvgPicture.asset(
                        'assets/ch15.svg',
                        width: 30,
                        height: 30,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                // Closest homework
                _ClosestHomeworkCard(
                  homework: summary.closestHomework,
                  dueLabel: summary.closestHomework == null
                      ? null
                      : _dueLabel(summary.closestHomework!, l10n, localeName),
                  onOpen: onOpenStudies,
                ),

                const SizedBox(height: 12),
                const DailyQuoteCard(),

                const SizedBox(height: 16),

                // Stats heading
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.hubYourStats,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: HubDesign.text,
                        ),
                      ),
                    ),
                    Text(
                      l10n.hubLast7Days,
                      style: const TextStyle(
                        fontSize: 11,
                        color: HubDesign.secondary,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Habit and timer statistics
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _HabitStatCard(
                        weekPercent: habits?.weekPercent ?? 0,
                        done: summary.habitsDone,
                        total: summary.habitsTotal,
                        bestStreak: habits?.bestStreak ?? 0,
                        onTap: onOpenHabits,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _TimerStatCard(
                        totalMinutes: totalMinutes,
                        sessions: sessionCount,
                        averageMinutes: averageMinutes,
                        onTap: onStartFocus,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Studies summary
                _StudiesSummaryCard(
                  done: homeworkStats?.doneLast7Days ?? 0,
                  todo: homeworkStats?.todoCount ?? 0,
                  late: homeworkStats?.lateNow ?? 0,
                  percent: homeworkStats?.onTimePercent,
                  onTap: onOpenStudies,
                ),

                const SizedBox(height: 12),

                // Weekly habit streak
                _WeeklyHabitCard(
                  days: habits?.days ?? const [],
                  perfectDays: perfectDays,
                  daysWithHabits: daysWithHabits,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Closest homework
// ---------------------------------------------------------------------------

class _ClosestHomeworkCard extends StatelessWidget {
  const _ClosestHomeworkCard({
    required this.homework,
    required this.dueLabel,
    required this.onOpen,
  });

  final Homework? homework;
  final String? dueLabel;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasHomework = homework != null;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: HubDesign.yellowSoft,
        borderRadius: BorderRadius.circular(21),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AppAssets.notePencil,
              width: 26,
              height: 26,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: hasHomework
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              l10n.hubClosestHomework,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 10,
                                color: HubDesign.yellowDark,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                dueLabel!,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: HubDesign.text,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        homework!.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: HubDesign.text,
                        ),
                      ),
                      if (homework!.subject.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          SubjectNames.display(homework!.subject, l10n.localeName),
                          style: const TextStyle(
                            fontSize: 11,
                            color: HubDesign.text,
                          ),
                        ),
                      ],
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.hubAllCaughtUp,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                          color: HubDesign.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        l10n.hubNoUnfinishedHomework,
                        style: const TextStyle(
                          fontSize: 11,
                          color: HubDesign.text,
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: onOpen,
            style: ElevatedButton.styleFrom(
              backgroundColor: HubDesign.blue,
              foregroundColor: HubDesign.text,
              elevation: 0,
              minimumSize: const Size(0, 36),
              padding: const EdgeInsets.symmetric(horizontal: 13),
              shape: const StadiumBorder(),
            ),
            child: Text(
              l10n.hubOpen,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Habit statistics
// ---------------------------------------------------------------------------

class _HabitStatCard extends StatelessWidget {
  const _HabitStatCard({
    required this.weekPercent,
    required this.done,
    required this.total,
    required this.bestStreak,
    required this.onTap,
  });

  final int weekPercent;
  final int done;
  final int total;
  final int bestStreak;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final progress = (weekPercent / 100).clamp(0.0, 1.0);

    return _StatCardShell(
      onTap: onTap,
      icon: Icons.checklist_rounded,
      iconBackground: HubDesign.greenSoft,
      label: l10n.hubHabits,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$weekPercent%',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: HubDesign.text,
            ),
          ),
          Text(
            l10n.hubHabitsToday(done, total, bestStreak),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: HubDesign.text,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: HubDesign.greenSoft,
              valueColor: const AlwaysStoppedAnimation<Color>(
                HubDesign.green,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Timer statistics
// ---------------------------------------------------------------------------

class _TimerStatCard extends StatelessWidget {
  const _TimerStatCard({
    required this.totalMinutes,
    required this.sessions,
    required this.averageMinutes,
    required this.onTap,
  });

  final int totalMinutes;
  final int sessions;
  final int averageMinutes;
  final VoidCallback onTap;

  String _duration(int minutes, AppLocalizations l10n) {
    final hours = minutes ~/ 60;
    final rest = minutes % 60;

    if (hours == 0) return l10n.hubMinutesShort(rest);
    if (rest == 0) return l10n.hubHoursShort(hours);

    return l10n.hubHoursMinutesShort(hours, rest);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return _StatCardShell(
      onTap: onTap,
      icon: Icons.timer_outlined,
      iconBackground: HubDesign.yellowSoft,
      label: l10n.hubTimer,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _duration(totalMinutes, l10n),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w900,
              color: HubDesign.text,
            ),
          ),
          Text(
            l10n.hubTimerSessions(sessions, averageMinutes),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: HubDesign.text,
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: (totalMinutes / 180).clamp(0.0, 1.0),
              minHeight: 7,
              backgroundColor: HubDesign.yellowSoft,
              valueColor: const AlwaysStoppedAnimation<Color>(
                HubDesign.yellow,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatCardShell extends StatelessWidget {
  const _StatCardShell({
    required this.onTap,
    required this.icon,
    required this.iconBackground,
    required this.label,
    required this.child,
  });

  final VoidCallback onTap;
  final IconData icon;
  final Color iconBackground;
  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HubDesign.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      icon,
                      size: 16,
                      color: HubDesign.text,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 11,
                      color: HubDesign.text,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Studies summary
// ---------------------------------------------------------------------------

class _StudiesSummaryCard extends StatelessWidget {
  const _StudiesSummaryCard({
    required this.done,
    required this.todo,
    required this.late,
    required this.percent,
    required this.onTap,
  });

  final int done;
  final int todo;
  final int late;
  final int? percent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Material(
      color: HubDesign.card,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(13, 12, 13, 13),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: HubDesign.blueSoft,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 16,
                      color: HubDesign.text,
                    ),
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      l10n.hubStudies,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: HubDesign.text,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 21,
                    color: HubDesign.secondary,
                  ),
                ],
              ),
              if (percent != null) ...[
                const SizedBox(height: 2),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(start: 37),
                    child: Text(
                      l10n.hubOnTimeThisWeek(percent!),
                      style: const TextStyle(
                        fontSize: 10,
                        color: HubDesign.secondary,
                      ),
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _StudyCount(
                    value: done,
                    label: l10n.hubDone,
                    color: HubDesign.greenSoft,
                  ),
                  const SizedBox(width: 18),
                  _StudyCount(
                    value: todo,
                    label: l10n.hubToDo,
                    color: HubDesign.blueSoft,
                  ),
                  const SizedBox(width: 18),
                  _StudyCount(
                    value: late,
                    label: l10n.hubLate,
                    color: HubDesign.redSoft,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StudyCount extends StatelessWidget {
  const _StudyCount({
    required this.value,
    required this.label,
    required this.color,
  });

  final int value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
          child: Text(
            '$value',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: HubDesign.text,
            ),
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            fontSize: 10,
            color: HubDesign.text,
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Weekly habit streak
// ---------------------------------------------------------------------------

class _WeeklyHabitCard extends StatelessWidget {
  const _WeeklyHabitCard({
    required this.days,
    required this.perfectDays,
    required this.daysWithHabits,
  });

  final List<DayProgress> days;
  final int perfectDays;
  final int daysWithHabits;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // Index 0 = Sunday ... 6 = Saturday (same as `weekday % 7`).
    final letters = [
      l10n.dayLetterSun,
      l10n.dayLetterMon,
      l10n.dayLetterTue,
      l10n.dayLetterWed,
      l10n.dayLetterThu,
      l10n.dayLetterFri,
      l10n.dayLetterSat,
    ];

    final totalDone = days.fold<int>(
      0,
      (sum, day) => sum + day.done,
    );

    final totalHabits = days.fold<int>(
      0,
      (sum, day) => sum + day.total,
    );

    final weeklyProgress =
        totalHabits == 0 ? 0.0 : (totalDone / totalHabits).clamp(0.0, 1.0);

    final hasSevenDays = days.length == 7;

    return Container(
      padding: const EdgeInsets.fromLTRB(13, 12, 13, 13),
      decoration: BoxDecoration(
        color: HubDesign.card,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.hubWeeklyStreak,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: HubDesign.text,
            ),
          ),

          const SizedBox(height: 16),

          // Weekly completion ring and summary.
          Row(
            children: [
              _WeeklyProgressRing(
                progress: weeklyProgress,
                percentage: (weeklyProgress * 100).round(),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.hubWeeklyCompletion,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        color: HubDesign.text,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      l10n.hubHabitsCompleted(totalDone, totalHabits),
                      style: const TextStyle(
                        fontSize: 11,
                        color: HubDesign.secondary,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: HubDesign.yellowSoft,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        l10n.hubPerfectDays(perfectDays, daysWithHabits),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: HubDesign.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Seven-day bar chart.
          SizedBox(
            height: 66,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (var i = 0; i < 7; i++)
                  Expanded(
                    child: _HabitDayBar(
                      label: hasSevenDays
                          ? letters[days[i].date.weekday % 7]
                          : letters[i],
                      fraction: hasSevenDays ? days[i].fraction : 0,
                      isToday: i == 6,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Weekly completion ring
// ---------------------------------------------------------------------------

class _WeeklyProgressRing extends StatelessWidget {
  const _WeeklyProgressRing({
    required this.progress,
    required this.percentage,
  });

  final double progress;
  final int percentage;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 66,
      height: 66,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: 1,
              strokeWidth: 7,
              backgroundColor: Colors.transparent,
              valueColor: AlwaysStoppedAnimation<Color>(
                HubDesign.muted.withValues(alpha: 0.35),
              ),
            ),
          ),
          SizedBox.expand(
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(end: progress),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOut,
              builder: (context, value, _) {
                return CircularProgressIndicator(
                  value: value,
                  strokeWidth: 7,
                  strokeCap: StrokeCap.round,
                  backgroundColor: Colors.transparent,
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    HubDesign.green,
                  ),
                );
              },
            ),
          ),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w900,
              color: HubDesign.text,
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Daily habit bar
// ---------------------------------------------------------------------------

class _HabitDayBar extends StatelessWidget {
  const _HabitDayBar({
    required this.label,
    required this.fraction,
    required this.isToday,
  });

  final String label;
  final double fraction;
  final bool isToday;

  @override
  Widget build(BuildContext context) {
    final height = 12 + (fraction.clamp(0.0, 1.0) * 32);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            height: height,
            decoration: BoxDecoration(
              color: fraction == 0
                  ? HubDesign.muted
                  : isToday
                      ? HubDesign.yellow
                      : HubDesign.green,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: HubDesign.text,
            ),
          ),
        ],
      ),
    );
  }
}