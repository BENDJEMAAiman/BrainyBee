
import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_summary.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/presentation/widgets/subject_color.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

class HabitsHubCard extends StatelessWidget {
  const HabitsHubCard({
    super.key,
    required this.done,
    required this.total,
    required this.onTap,
  });

  final int done;
  final int total;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : (done / total).clamp(0.0, 1.0);

    return _HubCardShell(
      icon: Icons.check_circle_rounded,
      iconBackground: AppColors.authBackground,
      title: 'Habits',
      subtitle: 'Your daily progress',
      onTap: onTap,
      child: total == 0
          ? const Text(
              'No habits yet. Tap to add your first one.',
              style: TextStyle(
                fontSize: 13,
                height: 1.4,
                color: AppColors.textFieldLabel,
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$done',
                      style: const TextStyle(
                        fontSize: 28,
                        height: 1,
                        fontWeight: FontWeight.w900,
                        color: AppColors.headingLarge,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 2),
                      child: Text(
                        '/ $total completed',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textFieldLabel,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${(progress * 100).round()}%',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: AppColors.brainyLogo,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: progress),
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOut,
                    builder: (context, value, _) {
                      return LinearProgressIndicator(
                        value: value,
                        minHeight: 11,
                        backgroundColor: AppColors.authBackground,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.primaryButtonBackground,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  done == total
                      ? 'Amazing! All habits done today!'
                      : '$done of $total habits done today',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textFieldLabel,
                  ),
                ),
              ],
            ),
    );
  }
}

class StudiesHubCard extends StatelessWidget {
  const StudiesHubCard({
    super.key,
    required this.upcomingClass,
    required this.homeworkDueToday,
    required this.onTap,
  });

  final UpcomingClass? upcomingClass;
  final int homeworkDueToday;
  final VoidCallback onTap;

  Widget _buildClassRow() {
    final next = upcomingClass;

    if (next == null) {
      return const _InfoRow(
        icon: Icons.schedule_rounded,
        child: Text(
          'Fill in your timetable to see your next class.',
          style: TextStyle(
            fontSize: 13,
            height: 1.4,
            color: AppColors.textFieldLabel,
          ),
        ),
      );
    }

    return _InfoRow(
      icon: Icons.schedule_rounded,
      child: Wrap(
        spacing: 8,
        runSpacing: 5,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          _SubjectTag(subject: next.subject),
          Text(
            next.whenText,
            style: TextStyle(
              fontSize: 13,
              fontWeight: next.isNow ? FontWeight.w800 : FontWeight.w600,
              color: next.isNow
                  ? AppColors.headingLarge
                  : AppColors.textFieldLabel,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeworkRow() {
    if (homeworkDueToday == 0) {
      return const _InfoRow(
        icon: Icons.check_circle_outline_rounded,
        child: Text(
          'No homework due today',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textFieldLabel,
          ),
        ),
      );
    }

    return _InfoRow(
      icon: Icons.assignment_outlined,
      child: Text(
        '$homeworkDueToday homework ${homeworkDueToday == 1 ? 'task' : 'tasks'} due today',
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: AppColors.headingLarge,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _HubCardShell(
      icon: Icons.menu_book_rounded,
      iconBackground: AppColors.authBackground,
      title: 'Studies',
      subtitle: 'Classes and homework',
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildClassRow(),
          const SizedBox(height: 13),
          Container(height: 1, color: AppColors.textFieldBorder),
          const SizedBox(height: 13),
          _buildHomeworkRow(),
        ],
      ),
    );
  }
}

class FocusHubCard extends StatelessWidget {
  const FocusHubCard({super.key, required this.onStart});

  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    return _HubCardShell(
      icon: Icons.timer_rounded,
      iconBackground: AppColors.textFieldBackground,
      title: 'Focus timer',
      subtitle: 'Make time for what matters',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Pick a duration and study without distractions.',
            style: TextStyle(
              fontSize: 13,
              height: 1.4,
              color: AppColors.textFieldLabel,
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: onStart,
            icon: const Icon(Icons.play_arrow_rounded, size: 22),
            label: const Text(
              'Start focus',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryButtonBackground,
              foregroundColor: AppColors.primaryButtonText,
              elevation: 0,
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HubCardShell extends StatelessWidget {
  const _HubCardShell({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.child,
    this.subtitle,
    this.onTap,
  });

  final IconData icon;
  final Color iconBackground;
  final String title;
  final String? subtitle;
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.buttonPrimary,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: AppColors.textFieldBorder),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: iconBackground,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icon,
                      size: 22,
                      color: AppColors.headingLarge,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w900,
                            color: AppColors.headingLarge,
                          ),
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            subtitle!,
                            style: const TextStyle(
                              fontSize: 11,
                              color: AppColors.textFieldLabel,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  if (onTap != null)
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 15,
                      color: AppColors.textFieldLabel,
                    ),
                ],
              ),
              const SizedBox(height: 16),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.child});

  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, size: 19, color: AppColors.textFieldLabel),
        const SizedBox(width: 10),
        Expanded(child: child),
      ],
    );
  }
}

class _SubjectTag extends StatelessWidget {
  const _SubjectTag({required this.subject});

  final String subject;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: SubjectColors.of(subject),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Text(
        subject,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w800,
          color: AppColors.headingLarge,
        ),
      ),
    );
  }
}