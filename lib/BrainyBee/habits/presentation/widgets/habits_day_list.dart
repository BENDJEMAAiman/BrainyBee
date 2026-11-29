import 'package:flutter/material.dart';

import 'package:mobile_app_project/BrainyBee/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habit_icons.dart';
import 'package:mobile_app_project/core/theme/app_colors.dart';

const List<String> _weekdayNames = [
  'Sun',
  'Mon',
  'Tue',
  'Wed',
  'Thu',
  'Fri',
  'Sat',
];

const List<String> _monthNames = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

enum _RowAction { edit, delete }

class HabitDayList extends StatelessWidget {
  const HabitDayList({
    super.key,
    required this.habits,
    required this.selectedDay,
    required this.today,
    required this.onToggle,
    required this.onAdd,
    required this.onEdit,
    required this.onDelete,
  });

  final List<Habit> habits;
  final DateTime selectedDay;
  final DateTime today;

  final void Function(Habit habit, bool done) onToggle;
  final VoidCallback onAdd;
  final void Function(Habit habit) onEdit;
  final void Function(Habit habit) onDelete;

  Future<void> _confirmDelete(BuildContext context, Habit habit) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        title: Text(
          'Delete "${habit.name}"?',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
          ),
        ),
        content: const Text(
          'This permanently deletes the habit and all of its progress. '
          'This cannot be undone.',
          style: TextStyle(
            fontSize: 14,
            height: 1.5,
            color: AppColors.textSecondary,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.textSecondary,
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.missed,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 11,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onDelete(habit);
    }
  }

  @override
  Widget build(BuildContext context) {
    final day = Habit.dateOnly(selectedDay);
    final todayOnly = Habit.dateOnly(today);
    final isToday = day == todayOnly;

    final visible = habits
        .where((habit) => !habit.isBeforeCreation(day))
        .toList();

    final doneCount = visible.where((habit) => habit.isDoneOn(day)).length;

    final dateText =
        '${_weekdayNames[day.weekday % 7]}, ${day.day} '
        '${_monthNames[day.month - 1]}';

    final dayLabel = isToday ? 'Today · $dateText' : dateText;

    final subtitle = visible.isEmpty
        ? dayLabel
        : '$dayLabel · $doneCount of ${visible.length} done';

    return Material(
      color: AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: AppColors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Habits',
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_rounded, size: 19),
                  label: const Text(
                    'Add',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    elevation: 0,
                    minimumSize: const Size(0, 40),
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (habits.isEmpty)
              const _EmptyMessage(
                title: 'No habits yet',
                text: 'Tap "Add" to start your first one.',
              )
            else if (visible.isEmpty)
              const _EmptyMessage(
                title: 'No habits on this day',
                text: 'Your habits start on the day you created them.',
              )
            else
              for (var i = 0; i < visible.length; i++) ...[
                _HabitRow(
                  key: ValueKey(visible[i].id),
                  habit: visible[i],
                  isDone: visible[i].isDoneOn(day),
                  streak: isToday
                      ? visible[i].currentStreak(todayOnly)
                      : 0,
                  onToggle: () =>
                      onToggle(visible[i], !visible[i].isDoneOn(day)),
                  onMenuAction: (action) {
                    if (action == _RowAction.edit) {
                      onEdit(visible[i]);
                    } else {
                      _confirmDelete(context, visible[i]);
                    }
                  },
                ),
                if (i < visible.length - 1)
                  const Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.border,
                  ),
              ],
          ],
        ),
      ),
    );
  }
}

class _HabitRow extends StatelessWidget {
  const _HabitRow({
    super.key,
    required this.habit,
    required this.isDone,
    required this.streak,
    required this.onToggle,
    required this.onMenuAction,
  });

  final Habit habit;
  final bool isDone;
  final int streak;
  final VoidCallback onToggle;
  final void Function(_RowAction action) onMenuAction;

  @override
  Widget build(BuildContext context) {
    final style = HabitIcons.styleFor(habit.iconKey);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: style.background,
            ),
            child: Icon(
              style.icon,
              size: 23,
              color: style.foreground,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.3,
                    fontWeight: FontWeight.w800,
                    color: isDone
                        ? AppColors.textSecondary
                        : AppColors.textPrimary,
                  ),
                ),
                if (streak > 0) ...[
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.local_fire_department_rounded,
                        size: 15,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        streak == 1 ? '1 day streak' : '$streak day streak',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          PopupMenuButton<_RowAction>(
            tooltip: 'More options',
            padding: EdgeInsets.zero,
            icon: const Icon(
              Icons.more_vert_rounded,
              color: AppColors.textSecondary,
              size: 21,
            ),
            color: AppColors.surface,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            onSelected: onMenuAction,
            itemBuilder: (menuContext) => const [
              PopupMenuItem<_RowAction>(
                value: _RowAction.edit,
                child: _MenuRow(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  color: AppColors.textPrimary,
                ),
              ),
              PopupMenuItem<_RowAction>(
                value: _RowAction.delete,
                child: _MenuRow(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete',
                  color: AppColors.missed,
                ),
              ),
            ],
          ),
          _CheckCircle(
            isDone: isDone,
            label: isDone
                ? 'Mark ${habit.name} as not done'
                : 'Mark ${habit.name} as done',
            onTap: onToggle,
          ),
        ],
      ),
    );
  }
}

class _CheckCircle extends StatelessWidget {
  const _CheckCircle({
    required this.isDone,
    required this.label,
    required this.onTap,
  });

  final bool isDone;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      checked: isDone,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? AppColors.done : Colors.transparent,
                border: Border.all(
                  color: isDone ? AppColors.done : AppColors.border,
                  width: 2,
                ),
              ),
              child: isDone
                  ? const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.onPrimary,
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({
    required this.title,
    required this.text,
  });

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.checklist_rounded,
              size: 30,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              height: 1.4,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}