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

/// Focus time (in minutes) that fills the timer progress bar.
const int _focusGoalMinutes = 180;

/// Screens this wide or narrower get the compact hero card.
const double _smallScreenWidth = 360;

/// Blue rounded button used by the hero card and the homework card.
final ButtonStyle _pillButtonStyle = ElevatedButton.styleFrom(
  backgroundColor: HubDesign.blue,
  foregroundColor: HubDesign.text,
  elevation: 0,
  minimumSize: const Size(0, 36),
  padding: const EdgeInsets.symmetric(horizontal: 13),
  shape: const StadiumBorder(),
);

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
      final day = Homework.dateOnly(session.date);
      return !day.isBefore(weekStart) && !day.isAfter(today);
    }).toList();

    final totalMinutes = recentSessions.fold<int>(
      0,
      (total, session) => total + session.minutes,
    );

    final sessionCount = recentSessions.length;

    final averageMinutes =
        sessionCount == 0 ? 0 : (totalMinutes / sessionCount).round();

    return Scaffold(
      backgroundColor: HubDesign.page,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
              children: [
                _HubHeroCard(
                  date: todayText,
                  title: l10n.hubToday,
                  onStartFocus: onStartFocus,
                ),
                const SizedBox(height: 16),

                // Quick access cards.
                Row(
                  children: [
                    Expanded(
                      child: _QuickHubCard(
                        icon: Icons.checklist_rounded,
                        iconBackground: HubDesign.greenSoft,
                        title: l10n.hubHabits,
                        value: '${summary.habitsDone}/${summary.habitsTotal}',
                        subtitle: l10n.hubHabitsToday(
                          summary.habitsDone,
                          summary.habitsTotal,
                          habits?.bestStreak ?? 0,
                        ),
                        onTap: onOpenHabits,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _QuickHubCard(
                        icon: Icons.timer_outlined,
                        iconBackground: HubDesign.yellowSoft,
                        title: l10n.hubTimer,
                        value: _formatHubDuration(totalMinutes, l10n),
                        subtitle: l10n.hubTimerSessions(
                          sessionCount,
                          averageMinutes,
                        ),
                        onTap: onStartFocus,
                      ),
                    ),
                    const SizedBox(width: 9),
                    Expanded(
                      child: _QuickHubCard(
                        icon: Icons.menu_book_rounded,
                        iconBackground: HubDesign.blueSoft,
                        title: l10n.hubStudies,
                        value: '${homeworkStats?.todoCount ?? 0}',
                        subtitle: l10n.hubToDo,
                        onTap: onOpenStudies,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Statistics overview.
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.hubYourStats,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: HubDesign.text,
                        ),
                      ),
                    ),
                    Text(
                      l10n.hubLast7Days,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: HubDesign.secondary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 11),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _HubDetailStatCard(
                        icon: Icons.check_circle_rounded,
                        iconBackground: HubDesign.greenSoft,
                        title: l10n.hubHabits,
                        value: '${habits?.weekPercent ?? 0}%',
                        subtitle: l10n.hubWeeklyCompletion,
                        progress: ((habits?.weekPercent ?? 0) / 100)
                            .clamp(0.0, 1.0),
                        progressColor: HubDesign.green,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _HubDetailStatCard(
                        icon: Icons.timer_outlined,
                        iconBackground: HubDesign.yellowSoft,
                        title: l10n.hubTimer,
                        value: _formatHubDuration(totalMinutes, l10n),
                        subtitle: l10n.hubTimerSessions(
                          sessionCount,
                          averageMinutes,
                        ),
                        progress: (totalMinutes / _focusGoalMinutes).clamp(0.0, 1.0),
                        progressColor: HubDesign.yellow,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Next homework.
                _ClosestHomeworkCard(
                  homework: summary.closestHomework,
                  dueLabel: summary.closestHomework == null
                      ? null
                      : _dueLabel(summary.closestHomework!, l10n, localeName),
                  onOpen: onOpenStudies,
                ),

                const SizedBox(height: 16),

                // Weekly ring and seven-day bar chart.
                _WeeklyHabitCard(
                  days: habits?.days ?? const [],
                  perfectDays: habits?.perfectDays ?? 0,
                  daysWithHabits: habits?.daysWithHabits ?? 0,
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
// Hub hero and compact overview cards
// ---------------------------------------------------------------------------

class _HubHeroCard extends StatelessWidget {
  const _HubHeroCard({
    required this.date,
    required this.title,
    required this.onStartFocus,
  });

  final String date;
  final String title;
  final VoidCallback onStartFocus;

  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.sizeOf(context).width <= _smallScreenWidth;

    return Container(
      padding: EdgeInsets.all(isSmall ? 11 : 14),
      decoration: BoxDecoration(
        color: HubDesign.card,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: HubDesign.divider),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: HubDesign.secondary,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: isSmall ? 19 : 23,
                    height: 1.2,
                    fontWeight: FontWeight.w900,
                    color: HubDesign.text,
                  ),
                ),
                const SizedBox(height: 10),
                DailyQuoteCard(isCompact: isSmall),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: onStartFocus,
                  icon: const Icon(Icons.play_arrow_rounded, size: 18),
                  label: Text(
                    AppLocalizations.of(context).hubStartFocus,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: _pillButtonStyle,
                ),
              ],
            ),
          ),
          SizedBox(width: isSmall ? 7 : 10),
          Container(
            width: isSmall ? 68 : 94,
            height: isSmall ? 84 : 112,
            padding: EdgeInsets.all(isSmall ? 6 : 8),
            decoration: BoxDecoration(
              color: HubDesign.page,
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: HubDesign.divider),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              'assets/ch15.svg',
              width: isSmall ? 54 : 78,
              height: isSmall ? 68 : 94,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickHubCard extends StatelessWidget {
  const _QuickHubCard({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final String value;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HubDesign.card,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 17, color: HubDesign.text),
              ),
              const SizedBox(height: 8),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  color: HubDesign.text,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.2,
                  fontWeight: FontWeight.w900,
                  color: HubDesign.text,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 9,
                    color: HubDesign.secondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _HubDetailStatCard extends StatelessWidget {
  const _HubDetailStatCard({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.progress,
    required this.progressColor,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final String value;
  final String subtitle;
  final double progress;
  final Color progressColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: HubDesign.card,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: HubDesign.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 27,
                height: 27,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 15, color: HubDesign.text),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: HubDesign.text,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: HubDesign.text,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            subtitle,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 10,
              color: HubDesign.secondary,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: iconBackground,
              valueColor: AlwaysStoppedAnimation<Color>(progressColor),
            ),
          ),
        ],
      ),
    );
  }
}

String _formatHubDuration(int minutes, AppLocalizations l10n) {
  final hours = minutes ~/ 60;
  final rest = minutes % 60;

  if (hours == 0) return l10n.hubMinutesShort(rest);
  if (rest == 0) return l10n.hubHoursShort(hours);
  return l10n.hubHoursMinutesShort(hours, rest);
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
            style: _pillButtonStyle,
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