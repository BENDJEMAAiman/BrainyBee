import 'package:material_ui/material_ui.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_icons.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habits_design.dart';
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
  final ValueChanged<Habit> onEdit;
  final ValueChanged<Habit> onDelete;

  Future<void> _confirmDelete(
    BuildContext context,
    Habit habit,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: HabitsDesign.cardBackground,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            'Delete "${habit.name}"?',
            style: const TextStyle(
              color: HabitsDesign.text,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: const Text(
            'This permanently deletes the habit and all its progress.',
            style: TextStyle(
              color: HabitsDesign.secondaryText,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text(
                'Delete',
                style: TextStyle(color: AppColors.brainyRed),
              ),
            ),
          ],
        );
      },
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

    final visibleHabits = habits
        .where((habit) => !habit.isBeforeCreation(day))
        .toList();

    final doneCount = visibleHabits
        .where((habit) => habit.isDoneOn(day))
        .length;

    final dateText =
        '${_weekdayNames[day.weekday % 7]}, ${day.day} ${_monthNames[day.month - 1]}';

    final subtitle = visibleHabits.isEmpty
        ? (isToday ? 'Today · $dateText' : dateText)
        : '${isToday ? 'Today · ' : ''}$dateText · $doneCount of ${visibleHabits.length} done';

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
      decoration: BoxDecoration(
        color: HabitsDesign.cardBackground,
        borderRadius: BorderRadius.circular(HabitsDesign.cardRadius),
      ),
      child: Column(
        children: [
          // Card heading
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Your Habits',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: HabitsDesign.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: HabitsDesign.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                onPressed: onAdd,
                icon: const Icon(Icons.add_rounded, size: 15),
                label: const Text(
                  'Add',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: HabitsDesign.yellow,
                  foregroundColor: HabitsDesign.text,
                  elevation: 0,
                  minimumSize: const Size(0, 30),
                  padding: const EdgeInsets.symmetric(horizontal: 11),
                  shape: const StadiumBorder(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          if (habits.isEmpty)
            const _EmptyMessage(
              title: 'No habits yet',
              message: 'Tap Add to start your first habit.',
            )
          else if (visibleHabits.isEmpty)
            const _EmptyMessage(
              title: 'No habits on this day',
              message: 'Your habits start on the day you created them.',
            )
          else
            for (var i = 0; i < visibleHabits.length; i++) ...[
              _HabitRow(
                key: ValueKey(visibleHabits[i].id),
                habit: visibleHabits[i],
                isDone: visibleHabits[i].isDoneOn(day),
                streak: isToday
                    ? visibleHabits[i].currentStreak(todayOnly)
                    : 0,
                onToggle: () {
                  onToggle(
                    visibleHabits[i],
                    !visibleHabits[i].isDoneOn(day),
                  );
                },
                onEdit: () => onEdit(visibleHabits[i]),
                onDelete: () => _confirmDelete(
                  context,
                  visibleHabits[i],
                ),
              ),
              if (i != visibleHabits.length - 1)
                const Divider(
                  height: 1,
                  thickness: 1,
                  color: HabitsDesign.divider,
                ),
            ],
        ],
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
    required this.onEdit,
    required this.onDelete,
  });

  final Habit habit;
  final bool isDone;
  final int streak;

  final VoidCallback onToggle;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final iconStyle = HabitIcons.styleFor(habit.iconKey);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          // Habit icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: iconStyle.background,
            ),
            child: Icon(
              iconStyle.icon,
              size: 19,
              color: iconStyle.foreground,
            ),
          ),
          const SizedBox(width: 9),

          // Habit title and streak
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  habit.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: HabitsDesign.text,
                  ),
                ),
                if (streak > 0) ...[
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      const Icon(
                        Icons.local_fire_department_rounded,
                        size: 11,
                        color: HabitsDesign.yellowDark,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        streak == 1 ? '1 day streak' : '$streak day streak',
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                          color: HabitsDesign.secondaryText,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // More options
          PopupMenuButton<_RowAction>(
            tooltip: 'More options',
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(
              minWidth: 35,
              minHeight: 35,
            ),
            icon: const Icon(
              Icons.more_vert_rounded,
              size: 17,
              color: HabitsDesign.text,
            ),
            color: HabitsDesign.cardBackground,
            onSelected: (action) {
              if (action == _RowAction.edit) {
                onEdit();
              } else {
                onDelete();
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: _RowAction.edit,
                child: Text('Edit'),
              ),
              PopupMenuItem(
                value: _RowAction.delete,
                child: Text('Delete'),
              ),
            ],
          ),

          // Completion button
          GestureDetector(
            onTap: onToggle,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone
                    ? HabitsDesign.green
                    : HabitsDesign.emptyCircle,
                border: Border.all(
                  color: isDone
                      ? HabitsDesign.green
                      : AppColors.textFieldBorder,
                  width: 1.5,
                ),
              ),
              child: isDone
                  ? const Icon(
                      Icons.check_rounded,
                      size: 17,
                      color: Colors.white,
                    )
                  : null,
            ),
          ),
          const SizedBox(width: 2),
        ],
      ),
    );
  }
}

class _EmptyMessage extends StatelessWidget {
  const _EmptyMessage({
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        children: [
          const Icon(
            Icons.check_circle_outline_rounded,
            size: 36,
            color: HabitsDesign.blue,
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: HabitsDesign.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 11,
              color: HabitsDesign.secondaryText,
            ),
          ),
        ],
      ),
    );
  }
}
