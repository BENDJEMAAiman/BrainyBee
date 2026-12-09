import 'package:material_ui/material_ui.dart';

import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_calender_card.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_form_sheet.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habits_day_list.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habits_design.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/month_picker_sheet.dart';
import 'package:mobile_app_project/core/theme/app_text_styles.dart';
import 'package:mobile_app_project/l10n/app_localizations.dart';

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

  final void Function(Habit habit, DateTime day, bool done) onDayToggled;
  final void Function(String name, String iconKey) onAddHabit;
  final void Function(Habit habit, String name, String iconKey) onEditHabit;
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

  @override
  void didUpdateWidget(covariant HabitsScreen oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (Habit.dateOnly(oldWidget.today) != _today) {
      _selectedDay = _today;
      _visibleMonth = _currentMonth;
    }
  }

  DateTime get _earliestMonth {
    DateTime? earliest;

    for (final habit in widget.habits) {
      final created = Habit.dateOnly(habit.createdAt);

      if (earliest == null || created.isBefore(earliest)) {
        earliest = created;
      }
    }

    if (earliest == null) return _currentMonth;

    final result = DateTime(earliest.year, earliest.month);

    return result.isAfter(_currentMonth) ? _currentMonth : result;
  }

  DateTime _weekStart(DateTime day) {
    final date = Habit.dateOnly(day);
    return date.subtract(Duration(days: date.weekday % 7));
  }

  void _changeWeek(int amount) {
    final nextDay = _selectedDay.add(Duration(days: amount * 7));

    if (nextDay.isAfter(_today)) return;

    final earliest = _earliestMonth;
    if (nextDay.isBefore(DateTime(earliest.year, earliest.month))) return;

    setState(() {
      _selectedDay = nextDay;
      _visibleMonth = DateTime(nextDay.year, nextDay.month);
    });
  }

  void _selectDay(DateTime day) {
    setState(() {
      _selectedDay = day;
      _visibleMonth = DateTime(day.year, day.month);
    });
  }

  Future<void> _pickMonth() async {
    final picked = await showMonthPickerSheet(
      context,
      selectedMonth: _visibleMonth,
      earliestMonth: _earliestMonth,
      latestMonth: _currentMonth,
    );

    if (picked == null || !mounted) return;

    setState(() {
      _visibleMonth = DateTime(picked.year, picked.month);

      if (picked.year == _today.year &&
          picked.month == _today.month) {
        _selectedDay = _today;
      } else {
        _selectedDay = DateTime(picked.year, picked.month + 1, 0);
      }
    });
  }

  Future<void> _addHabit() async {
    final result = await showHabitFormSheet(context);

    if (result != null && mounted) {
      widget.onAddHabit(result.name, result.iconKey);
    }
  }

  Future<void> _editHabit(Habit habit) async {
    final result = await showHabitFormSheet(
      context,
      initial: HabitFormData(
        name: habit.name,
        iconKey: habit.iconKey,
      ),
    );

    if (result != null && mounted) {
      widget.onEditHabit(habit, result.name, result.iconKey);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selectedDay = Habit.dateOnly(_selectedDay);
    final earliestMonth = _earliestMonth;

    final canGoBack = _selectedDay.isAfter(
      DateTime(earliestMonth.year, earliestMonth.month),
    );

    final canGoForward = _weekStart(_selectedDay)
        .add(const Duration(days: 13))
        .isBefore(_today.add(const Duration(days: 1)));

    return Scaffold(
      backgroundColor: HabitsDesign.pageBackground,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
              children: [
                Text(
                  l10n.habitsTitle,
                  style: AppTextStyles.headingLarge,
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.habitsTagline,
                  style: AppTextStyles.headingMedium,
                ),
                const SizedBox(height: 14),

                HabitCalendarCard(
                  habits: widget.habits,
                  visibleMonth: _visibleMonth,
                  selectedDay: selectedDay,
                  today: _today,
                  canGoBack: canGoBack,
                  canGoForward: canGoForward,
                  onPreviousWeek: () => _changeWeek(-1),
                  onNextWeek: () => _changeWeek(1),
                  onTitleTap: _pickMonth,
                  onDaySelected: _selectDay,
                ),

                const SizedBox(height: 12),

                HabitDayList(
                  habits: widget.habits,
                  selectedDay: selectedDay,
                  today: _today,
                  onToggle: (habit, done) {
                    widget.onDayToggled(habit, selectedDay, done);
                  },
                  onAdd: _addHabit,
                  onEdit: _editHabit,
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