import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_stats.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_summary.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/model/hub_updates.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/focus_session_model.dart';

enum HubStatus { loading, ready, failure }

class HubState {
  const HubState({
    required this.now,
    this.status = HubStatus.loading,
    this.habits = const [],
    this.timetable = const Timetable(),
    this.homeworks = const [],
    this.sessions = const [],
  });

  final HubStatus status;
  final List<Habit> habits;
  final Timetable timetable;
  final List<Homework> homeworks;
  final List<FocusSession> sessions;
  final DateTime now;

  HubSummary get summary => HubSummary.from(
    habits: habits,
    timetable: timetable,
    homeworks: homeworks,
    now: now,
  );

  List<HubUpdate> get updates =>
      HubUpdates.build(habits: habits, homeworks: homeworks, now: now);

  HubStats get stats =>
      HubStats.from(habits: habits, homeworks: homeworks, now: now);

  HubState copyWith({
    HubStatus? status,
    List<Habit>? habits,
    Timetable? timetable,
    List<Homework>? homeworks,
    List<FocusSession>? sessions,
    DateTime? now,
  }) {
    return HubState(
      status: status ?? this.status,
      habits: habits ?? this.habits,
      timetable: timetable ?? this.timetable,
      homeworks: homeworks ?? this.homeworks,
      sessions: sessions ?? this.sessions,
      now: now ?? this.now,
    );
  }
}
