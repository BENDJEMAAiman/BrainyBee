import 'package:flutter/material.dart';

import 'package:mobile_app_project/BrainyBee/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habit_icons.dart';
import 'package:mobile_app_project/core/theme/bee_colors.dart';

const List<String> _weekdayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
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

/// "Your Habits" for the selected day: a row per habit with a round check, and
/// an Add button.
///
/// It owns no data. It reports what the user did through the callbacks. It asks
/// for confirmation before a delete, and only reports it once confirmed.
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

  /// The user tapped the check of [habit]. [done] is the NEW state.
  final void Function(Habit habit, bool done) onToggle;

  /// The user pressed "Add".
  final VoidCallback onAdd;

  /// The user chose "Edit" for [habit].
  final void Function(Habit habit) onEdit;

  /// The user confirmed deleting [habit].
  final void Function(Habit habit) onDelete;

  Future<void> _confirmDelete(BuildContext context, Habit habit) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: BeeColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Delete "${habit.name}"?',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: BeeColors.ink,
          ),
        ),
        content: const Text(
          'This permanently deletes the habit and all of its progress. '
          'This cannot be undone.',
          style: TextStyle(color: BeeColors.inkMuted),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            style: TextButton.styleFrom(foregroundColor: BeeColors.inkMuted),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: BeeColors.red,
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Delete',
              style: TextStyle(fontWeight: FontWeight.w700),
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

    // A habit does not exist on the days before it was created.
    final visible = habits.where((habit) => !habit.isBeforeCreation(day)).toList();
    final doneCount = visible.where((habit) => habit.isDoneOn(day)).length;

    final dateText =
        '${_weekdayNames[day.weekday % 7]}, ${day.day} '
        '${_monthNames[day.month - 1]}';
    final dayLabel = isToday ? 'Today · $dateText' : dateText;
    final subtitle = visible.isEmpty
        ? dayLabel
        : '$dayLabel · $doneCount of ${visible.length} done';

    return Material(
      color: BeeColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: BeeColors.fieldBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ---- Title, day and Add button ----
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your Habits',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: BeeColors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 13,
                          color: BeeColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: const Text(
                    'Add',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: BeeColors.amber,
                    foregroundColor: BeeColors.ink,
                    elevation: 0,
                    minimumSize: const Size(0, 38),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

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
                  streak: isToday ? visible[i].currentStreak(todayOnly) : 0,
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
                  const Divider(height: 1, color: BeeColors.fieldBorder),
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

  /// The current streak, or 0 to hide it (it is only shown for today).
  final int streak;
  final VoidCallback onToggle;
  final void Function(_RowAction action) onMenuAction;

  @override
  Widget build(BuildContext context) {
    final style = HabitIcons.styleFor(habit.iconKey);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: style.background,
            ),
            child: Icon(style.icon, size: 24, color: style.foreground),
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
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: BeeColors.ink,
                  ),
                ),
                if (streak > 0) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        size: 16,
                        color: BeeColors.orange,
                      ),
                      const SizedBox(width: 3),
                      Text(
                        streak == 1 ? '1 day streak' : '$streak day streak',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: BeeColors.inkMuted,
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
            icon: const Icon(Icons.more_vert_rounded, color: BeeColors.hint),
            color: BeeColors.surface,
            surfaceTintColor: Colors.transparent,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            onSelected: onMenuAction,
            itemBuilder: (menuContext) => const [
              PopupMenuItem<_RowAction>(
                value: _RowAction.edit,
                child: _MenuRow(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  color: BeeColors.ink,
                ),
              ),
              PopupMenuItem<_RowAction>(
                value: _RowAction.delete,
                child: _MenuRow(
                  icon: Icons.delete_outline_rounded,
                  label: 'Delete',
                  color: BeeColors.red,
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

/// The round check on the right. The tap area is 44 x 44 so it is easy to hit
/// with a thumb, even though the circle itself is smaller.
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
                color: isDone ? BeeColors.green : Colors.transparent,
                border: Border.all(
                  color: isDone ? BeeColors.green : BeeColors.fieldBorder,
                  width: 2,
                ),
              ),
              child: isDone
                  ? const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: Colors.white,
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
          style: TextStyle(fontWeight: FontWeight.w600, color: color),
        ),
      ],
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({required this.title, required this.text});

  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 28),
      child: Column(
        children: [
          const Icon(Icons.checklist_rounded, size: 44, color: BeeColors.amber),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: BeeColors.ink,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(color: BeeColors.inkMuted),
          ),
        ],
      ),
    );
  }
}