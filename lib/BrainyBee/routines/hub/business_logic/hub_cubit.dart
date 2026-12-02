import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/hub/business_logic/hub_state.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/focus_session_model.dart';

class HubCubit extends Cubit<HubState> {
  HubCubit({
    required this._habitRepository,
    required this._studiesRepository,
    required this._timerRepository,
    DateTime Function()? now,
  }) : _clock = now ?? DateTime.now,
       super(HubState(now: (now ?? DateTime.now)()));

  final HabitRepository _habitRepository;
  final StudiesRepository _studiesRepository;
  final TimerRepository _timerRepository;
  final DateTime Function() _clock;

  StreamSubscription<List<Habit>>? _habitsSubscription;
  StreamSubscription<Timetable>? _timetableSubscription;
  StreamSubscription<List<Homework>>? _homeworksSubscription;
  StreamSubscription<List<FocusSession>>? _sessionsSubscription;

  Timer? _hourTimer;

  bool _habitsLoaded = false;
  bool _timetableLoaded = false;
  bool _homeworksLoaded = false;
  bool _sessionsLoaded = false;

  void start() {
    _habitsSubscription?.cancel();
    _timetableSubscription?.cancel();
    _homeworksSubscription?.cancel();
    _sessionsSubscription?.cancel();

    _habitsLoaded = false;
    _timetableLoaded = false;
    _homeworksLoaded = false;
    _sessionsLoaded = false;

    emit(state.copyWith(status: HubStatus.loading));

    _habitsSubscription = _habitRepository.watchHabits().listen((habits) {
      _habitsLoaded = true;
      _emitData(habits: habits);
    }, onError: _onLoadError);

    _timetableSubscription = _studiesRepository.watchTimetable().listen((
      timetable,
    ) {
      _timetableLoaded = true;
      _emitData(timetable: timetable);
    }, onError: _onLoadError);

    _homeworksSubscription = _studiesRepository.watchHomeworks().listen((
      homeworks,
    ) {
      _homeworksLoaded = true;
      _emitData(homeworks: homeworks);
    }, onError: _onLoadError);

    _sessionsSubscription = _timerRepository.watchSessions().listen((sessions) {
      _sessionsLoaded = true;
      _emitData(sessions: sessions);
    }, onError: _onLoadError);

    refreshNow();
    _scheduleHourRefresh();
  }

  void _emitData({
    List<Habit>? habits,
    Timetable? timetable,
    List<Homework>? homeworks,
    List<FocusSession>? sessions,
  }) {
    final allLoaded =
        _habitsLoaded &&
        _timetableLoaded &&
        _homeworksLoaded &&
        _sessionsLoaded;

    emit(
      state.copyWith(
        status: allLoaded ? HubStatus.ready : HubStatus.loading,
        habits: habits,
        timetable: timetable,
        homeworks: homeworks,
        sessions: sessions,
      ),
    );
  }

  void _onLoadError(Object error) {
    emit(state.copyWith(status: HubStatus.failure));
  }

  void refreshNow() {
    final now = _clock();
    final old = state.now;

    final sameHour =
        now.year == old.year &&
        now.month == old.month &&
        now.day == old.day &&
        now.hour == old.hour;

    if (!sameHour) {
      emit(state.copyWith(now: now));
    }
  }

  void _scheduleHourRefresh() {
    _hourTimer?.cancel();

    final now = _clock();
    final nextHour = DateTime(now.year, now.month, now.day, now.hour + 1);
    final wait = nextHour.difference(now) + const Duration(seconds: 1);

    _hourTimer = Timer(wait, () {
      refreshNow();
      _scheduleHourRefresh();
    });
  }

  @override
  Future<void> close() async {
    await _habitsSubscription?.cancel();
    await _timetableSubscription?.cancel();
    await _homeworksSubscription?.cancel();
    await _sessionsSubscription?.cancel();

    _hourTimer?.cancel();

    return super.close();
  }
}
