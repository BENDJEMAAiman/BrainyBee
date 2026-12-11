import 'dart:async';

import 'package:mobile_app_project/BrainyBee/routines/habits/data/habit_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/habits/model/habit_model.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Habits stored in SQLite, with a copy sent to Firestore.
///
/// Same idea as the old local repository: the list is also kept in memory and
/// listeners are told FIRST, then the database is written.
class SqliteHabitRepository implements HabitRepository, CloudSyncable {
  SqliteHabitRepository._(this._db, this._cloud, this._habits);

  /// Call once at startup. Also moves habits saved by the old
  /// shared_preferences version into the database (only the first time).
  static Future<SqliteHabitRepository> create({
    required LocalStore db,
    required RemoteStore cloud,
    required SharedPreferences prefs,
  }) async {
    await db.importLegacyList(_table, prefs.getString(_legacyKey));

    final habits = <Habit>[];
    for (final map in await db.readAll(_table)) {
      try {
        habits.add(Habit.fromMap(map));
      } catch (_) {
        // Skip a damaged habit.
      }
    }
    return SqliteHabitRepository._(db, cloud, habits);
  }

  static const String _table = Tables.habits;
  static const String _legacyKey = 'habits_v1';

  final LocalStore _db;
  final RemoteStore _cloud;
  final StreamController<List<Habit>> _changes =
      StreamController<List<Habit>>.broadcast();
  List<Habit> _habits;

  @override
  Stream<List<Habit>> watchHabits() async* {
    yield List<Habit>.unmodifiable(_habits);
    yield* _changes.stream;
  }

  @override
  Future<void> saveHabit(Habit habit) async {
    final updated = List<Habit>.of(_habits);
    final index = updated.indexWhere((existing) => existing.id == habit.id);
    if (index == -1) {
      updated.add(habit);
    } else {
      updated[index] = habit;
    }
    _habits = updated;
    _changes.add(List<Habit>.unmodifiable(_habits));

    await _db.upsert(_table, habit.id, habit.toMap());
    unawaited(_cloud.push(_table, habit.id, habit.toMap()));
  }

  @override
  Future<void> deleteHabit(String habitId) async {
    _habits = _habits.where((habit) => habit.id != habitId).toList();
    _changes.add(List<Habit>.unmodifiable(_habits));

    await _db.delete(_table, habitId);
    unawaited(_cloud.remove(_table, habitId));
  }

  @override
  String generateId() => DateTime.now().microsecondsSinceEpoch.toString();

  /// Called after sign-in: habits that exist only in the cloud are added
  /// here, habits that exist only here are sent to the cloud.
  @override
  Future<void> pullFromCloud() async {
    final remote = await _cloud.pullAll(_table);
    final localIds = _habits.map((habit) => habit.id).toSet();
    final remoteIds = <String>{};
    final merged = List<Habit>.of(_habits);
    var changed = false;

    for (final map in remote) {
      try {
        final habit = Habit.fromMap(map);
        remoteIds.add(habit.id);
        if (!localIds.contains(habit.id)) {
          merged.add(habit);
          await _db.upsert(_table, habit.id, habit.toMap());
          changed = true;
        }
      } catch (_) {
        // Skip a damaged cloud document.
      }
    }

    if (changed) {
      _habits = merged;
      _changes.add(List<Habit>.unmodifiable(_habits));
    }

    for (final habit in _habits) {
      if (!remoteIds.contains(habit.id)) {
        unawaited(_cloud.push(_table, habit.id, habit.toMap()));
      }
    }
  }
}