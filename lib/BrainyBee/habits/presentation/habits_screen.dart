import 'package:flutter/material.dart';

import 'package:mobile_app_project/BrainyBee/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habit_calender_card.dart';

import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habit_form_sheet.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/habits_day_list.dart';
import 'package:mobile_app_project/BrainyBee/habits/presentation/widgets/month_picker_sheet.dart';
import 'package:mobile_app_project/core/theme/bee_colors.dart';

/// The Habits page: a month calendar, and under it the habits of the selected
/// day with a round check each.
///
/// This screen owns NO habit data. It draws the [habits] it receives and
/// reports what the user did through the callbacks. It only remembers which
/// month is shown and which day is selected, because those are purely visual.
class HabitsScreen extends StatefulWidget {
  const HabitsScreen({
    super.key,
    required this.habits,
    required this.today,
    required this.onDayToggled,
    required this.onAddHabit,
    required this.onEditHabit,
    required this.onDeleteHabit,
  });

  final List<Habit> habits;
  final DateTime today;

  /// A day of [habit] was marked done ([done] = true) or undone.
  final void Function(Habit habit, DateTime day, bool done) onDayToggled;

  /// The user filled in the "new habit" form.
  final void Function(String name, String iconKey) onAddHabit;

  /// The user saved changes to [habit] in the edit form.
  final void Function(Habit habit, String name, String iconKey) onEditHabit;

  /// The user confirmed deleting [habit].
  final void Function(Habit habit) onDeleteHabit;

  @override
  State<HabitsScreen> createState() => _HabitsScreenState();
}

class _HabitsScreenState extends State<HabitsScreen> {
  late DateTime _visibleMonth;
  late DateTime _selectedDay;

  DateTime get _today => Habit.dateOnly(widget.today);
  DateTime get _currentMonth => DateTime(_today.year, _today.month);

  @override
  void initState() {
    super.initState();
    _visibleMonth = _currentMonth;
    _selectedDay = _today;
  }

  /// The first month the user can go back to: the month of the oldest habit.
  DateTime get _earliestMonth {
    DateTime? earliest;
    for (final habit in widget.habits) {
      final created = Habit.dateOnly(habit.createdAt);
      if (earliest == null || created.isBefore(earliest)) earliest = created;
    }
    if (earliest == null) return _currentMonth;

    final month = DateTime(earliest.year, earliest.month);
    return month.isAfter(_currentMonth) ? _currentMonth : month;
  }

  /// The day to select when a month is opened: today for the current month,
  /// otherwise the last day of that month.
  DateTime _defaultDayFor(DateTime month) {
    if (month.year == _today.year && month.month == _today.month) {
      return _today;
    }
    return DateTime(month.year, month.month + 1, 0);
  }

  void _goToMonth(DateTime month) {
    setState(() {
      _visibleMonth = DateTime(month.year, month.month);
      _selectedDay = _defaultDayFor(_visibleMonth);
    });
  }

  Future<void> _pickMonth(DateTime visibleMonth) async {
    final picked = await showMonthPickerSheet(
      context,
      selectedMonth: visibleMonth,
      earliestMonth: _earliestMonth,
      latestMonth: _currentMonth,
    );
    if (picked != null) _goToMonth(picked);
  }

  Future<void> _openAddSheet() async {
    final data = await showHabitFormSheet(context);
    if (data != null) {
      widget.onAddHabit(data.name, data.iconKey);
    }
  }

  Future<void> _openEditSheet(Habit habit) async {
    final data = await showHabitFormSheet(
      context,
      initial: HabitFormData(name: habit.name, iconKey: habit.iconKey),
    );
    if (data != null) {
      widget.onEditHabit(habit, data.name, data.iconKey);
    }
  }

  @override
  Widget build(BuildContext context) {
    final earliest = _earliestMonth;
    final latest = _currentMonth;

    // Keep what is shown inside the allowed range (for example after the
    // oldest habit was deleted), and keep the selected day inside the month.
    var month = _visibleMonth;
    if (month.isBefore(earliest)) month = earliest;
    if (month.isAfter(latest)) month = latest;

    var selected = _selectedDay;
    if (selected.year != month.year || selected.month != month.month) {
      selected = _defaultDayFor(month);
    }
    if (selected.isAfter(_today)) selected = _today;

    final canPop = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: BeeColors.pageBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // Keeps the layout tidy on wide screens (e.g. Chrome).
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
              children: [
                // ---- Header ----
                Row(
                  children: [
                    if (canPop) ...[
                      _BackButton(
                        onTap: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(width: 12),
                    ],
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Habits',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: BeeColors.ink,
                            ),
                          ),
                          Text(
                            'Small steps. Big buzz.',
                            style: TextStyle(
                              fontSize: 14,
                              color: BeeColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // ---- Calendar ----
                HabitCalendarCard(
                  habits: widget.habits,
                  visibleMonth: month,
                  selectedDay: selected,
                  today: _today,
                  canGoBack: month.isAfter(earliest),
                  canGoForward: month.isBefore(latest),
                  onPreviousMonth: () =>
                      _goToMonth(DateTime(month.year, month.month - 1)),
                  onNextMonth: () =>
                      _goToMonth(DateTime(month.year, month.month + 1)),
                  onTitleTap: () => _pickMonth(month),
                  onDaySelected: (day) => setState(() {
                    _visibleMonth = DateTime(day.year, day.month);
                    _selectedDay = day;
                  }),
                ),
                const SizedBox(height: 16),

                // ---- Habits of the selected day ----
                HabitDayList(
                  habits: widget.habits,
                  selectedDay: selected,
                  today: _today,
                  onToggle: (habit, done) =>
                      widget.onDayToggled(habit, selected, done),
                  onAdd: _openAddSheet,
                  onEdit: _openEditSheet,
                  onDelete: widget.onDeleteHabit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The round back arrow at the top left.
class _BackButton extends StatelessWidget {
  const _BackButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Back',
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: BeeColors.surface,
            border: Border.all(color: BeeColors.fieldBorder),
          ),
          child: const Icon(
            Icons.arrow_back_rounded,
            size: 22,
            color: BeeColors.ink,
          ),
        ),
      ),
    );
  }
}