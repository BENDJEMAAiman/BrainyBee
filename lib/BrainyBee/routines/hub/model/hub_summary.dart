

import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/presentation/widgets/habit_progress.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';

class UpcomingClass {
  const UpcomingClass({
    required this.subject,
    required this.dayIndex,
    required this.slotIndex,
    required this.isNow,
    required this.daysAhead,
  });

  final String subject;
  final int dayIndex;
  final int slotIndex;
  final bool isNow;
  final int daysAhead;

  String get whenText {
    final slot = TimetableLayout.slotLabel(slotIndex);

    if (isNow) return 'Now · $slot';
    if (daysAhead == 0) return 'Today · $slot';
    if (daysAhead == 1) return 'Tomorrow · $slot';

    return '${TimetableLayout.dayNames[dayIndex]} · $slot';
  }
}

class HubSummary {
  const HubSummary({
    required this.habitsDone,
    required this.habitsTotal,
    required this.upcomingClass,
    required this.homeworkDueToday,
    required this.homeworkMissed,
    required this.closestHomework,
  });

  factory HubSummary.from({
    required List<Habit> habits,
    required Timetable timetable,
    required List<Homework> homeworks,
    required DateTime now,
  }) {
    final habitsToday = HabitProgress.forDay(habits, now);
    final groups = HomeworkGroups.from(homeworks, now);

    final unfinished = [
      ...groups.todo,
      ...groups.missed,
    ]..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    return HubSummary(
      habitsDone: habitsToday.done,
      habitsTotal: habitsToday.total,
      upcomingClass: _findUpcomingClass(timetable, now),
      homeworkDueToday: groups.todo
          .where((homework) => homework.daysUntilDue(now) == 0)
          .length,
      homeworkMissed: groups.missed.length,
      closestHomework: unfinished.isEmpty ? null : unfinished.first,
    );
  }

  final int habitsDone;
  final int habitsTotal;
  final UpcomingClass? upcomingClass;
  final int homeworkDueToday;
  final int homeworkMissed;
  final Homework? closestHomework;

  static UpcomingClass? _findUpcomingClass(
    Timetable timetable,
    DateTime now,
  ) {
    for (var offset = 0; offset <= 7; offset++) {
      final date = DateTime(now.year, now.month, now.day + offset);
      final day = TimetableLayout.dayIndexFor(date);

      if (day == null) continue;

      for (var slot = 0; slot < TimetableLayout.slotCount; slot++) {
        final subject = timetable.subjectAt(day, slot);
        if (subject.isEmpty) continue;

        if (offset == 0) {
          final startHour = TimetableLayout.slotStartHours[slot];
          if (now.hour > startHour) continue;

          return UpcomingClass(
            subject: subject,
            dayIndex: day,
            slotIndex: slot,
            isNow: now.hour == startHour,
            daysAhead: 0,
          );
        }

        return UpcomingClass(
          subject: subject,
          dayIndex: day,
          slotIndex: slot,
          isNow: false,
          daysAhead: offset,
        );
      }
    }

    return null;
  }
}