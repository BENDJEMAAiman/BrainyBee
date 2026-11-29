import 'package:flutter/material.dart';

import 'package:mobile_app_project/BrainyBee/hub/model/hub_stats.dart';
import 'package:mobile_app_project/BrainyBee/hub/model/hub_summary.dart';
import 'package:mobile_app_project/BrainyBee/hub/model/hub_updates.dart';
import 'package:mobile_app_project/BrainyBee/hub/presentation/widgets/hub_cards.dart';
import 'package:mobile_app_project/BrainyBee/hub/presentation/widgets/hub_stats_card.dart';
import 'package:mobile_app_project/BrainyBee/hub/presentation/widgets/hub_updates_card.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

const List<String> _weekdayNames = [
  'Sunday',
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
];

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

class HubScreen extends StatelessWidget {
  const HubScreen({
    super.key,
    required this.summary,
    required this.updates,
    required this.stats,
    required this.now,
    required this.onOpenHabits,
    required this.onOpenStudies,
    required this.onStartFocus,
  });

  final HubSummary summary;
  final List<HubUpdate> updates;
  final HubStats stats;
  final DateTime now;

  final VoidCallback onOpenHabits;
  final VoidCallback onOpenStudies;
  final VoidCallback onStartFocus;

  @override
  Widget build(BuildContext context) {
    final dateText =
        '${_weekdayNames[now.weekday % 7]}, ${now.day} '
        '${_monthNames[now.month - 1]}';

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                // BrainyBee top header.
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: AppColors.buttercreamSoft,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '🐝',
                        style: TextStyle(fontSize: 23),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Text(
                        'BrainyBee',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.wb_sunny_rounded,
                            size: 15,
                            color: AppColors.primary,
                          ),
                          SizedBox(width: 5),
                          Text(
                            'Your day',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: AppColors.textPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // Date and greeting.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Today',
                            style: TextStyle(
                              fontSize: 30,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            dateText,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: AppColors.buttercreamSoft,
                        borderRadius: BorderRadius.circular(22),
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        '🐝',
                        style: TextStyle(fontSize: 37),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Latest updates.
                LatestUpdatesCard(
                  updates: updates,
                  onOpenHabits: onOpenHabits,
                  onOpenStudies: onOpenStudies,
                ),

                const SizedBox(height: 14),

                // Habits.
                HabitsHubCard(
                  done: summary.habitsDone,
                  total: summary.habitsTotal,
                  onTap: onOpenHabits,
                ),

                const SizedBox(height: 14),

                // Studies.
                StudiesHubCard(
                  upcomingClass: summary.upcomingClass,
                  homeworkDueToday: summary.homeworkDueToday,
                  onTap: onOpenStudies,
                ),

                const SizedBox(height: 14),

                // Focus timer.
                FocusHubCard(onStart: onStartFocus),

                // Weekly statistics are shown only when data exists.
                if (stats.hasAny) ...[
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Your progress',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w900,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.buttercreamSoft,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Last 7 days',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  HubStatsCard(stats: stats),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}