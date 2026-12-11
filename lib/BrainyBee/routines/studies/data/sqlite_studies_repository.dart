import 'dart:async';

import 'package:mobile_app_project/BrainyBee/routines/studies/data/studies_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/homework_model.dart';
import 'package:mobile_app_project/BrainyBee/routines/studies/model/timetable_model.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Timetable and homework stored in SQLite, with a copy sent to Firestore.
class SqliteStudiesRepository implements StudiesRepository, CloudSyncable {
  SqliteStudiesRepository._(
    this._db,
    this._cloud,
    this._timetable,
    this._homeworks,
  );

  /// Call once at startup. Also moves data saved by the old shared_preferences
  /// version into the database (only the first time).
  static Future<SqliteStudiesRepository> create({
    required LocalStore db,
    required RemoteStore cloud,
    required SharedPreferences prefs,
  }) async {
    await db.importLegacyMap(
      _timetableTable,
      _timetableId,
      prefs.getString(_legacyTimetableKey),
    );
    await db.importLegacyList(
      _homeworkTable,
      prefs.getString(_legacyHomeworksKey),
    );

    var timetable = const Timetable();
    for (final map in await db.readAll(_timetableTable)) {
      try {
        timetable = Timetable.fromMap(map);
      } catch (_) {}
    }

    final homeworks = <Homework>[];
    for (final map in await db.readAll(_homeworkTable)) {
      try {
        homeworks.add(Homework.fromMap(map));
      } catch (_) {
        // Skip a damaged homework.
      }
    }
    return SqliteStudiesRepository._(db, cloud, timetable, homeworks);
  }

  static const String _timetableTable = Tables.timetable;
  static const String _homeworkTable = Tables.homeworks;
  static const String _timetableId = 'main';
  static const String _legacyTimetableKey = 'timetable_v1';
  static const String _legacyHomeworksKey = 'homeworks_v1';

  final LocalStore _db;
  final RemoteStore _cloud;
  final StreamController<Timetable> _timetableChanges =
      StreamController<Timetable>.broadcast();
  final StreamController<List<Homework>> _homeworkChanges =
      StreamController<List<Homework>>.broadcast();

  Timetable _timetable;
  List<Homework> _homeworks;

  // --- Timetable -------------------------------------------------------------

  @override
  Stream<Timetable> watchTimetable() async* {
    yield _timetable;
    yield* _timetableChanges.stream;
  }

  @override
  Future<void> saveTimetable(Timetable timetable) async {
    _timetable = timetable;
    _timetableChanges.add(timetable);

    await _db.upsert(_timetableTable, _timetableId, timetable.toMap());
    unawaited(_cloud.push(_timetableTable, _timetableId, timetable.toMap()));
  }

  // --- Homework --------------------------------------------------------------

  @override
  Stream<List<Homework>> watchHomeworks() async* {
    yield List<Homework>.unmodifiable(_homeworks);
    yield* _homeworkChanges.stream;
  }

  @override
  Future<void> saveHomework(Homework homework) async {
    final updated = List<Homework>.of(_homeworks);
    final index = updated.indexWhere((existing) => existing.id == homework.id);
    if (index == -1) {
      updated.add(homework);
    } else {
      updated[index] = homework;
    }
    _homeworks = updated;
    _homeworkChanges.add(List<Homework>.unmodifiable(_homeworks));

    await _db.upsert(_homeworkTable, homework.id, homework.toMap());
    unawaited(_cloud.push(_homeworkTable, homework.id, homework.toMap()));
  }

  @override
  Future<void> deleteHomework(String homeworkId) async {
    _homeworks =
        _homeworks.where((homework) => homework.id != homeworkId).toList();
    _homeworkChanges.add(List<Homework>.unmodifiable(_homeworks));

    await _db.delete(_homeworkTable, homeworkId);
    unawaited(_cloud.remove(_homeworkTable, homeworkId));
  }

  @override
  String generateId() => DateTime.now().microsecondsSinceEpoch.toString();

  // --- Cloud -----------------------------------------------------------------

  /// Called after sign-in. Cloud-only items are added here, local-only items
  /// are sent to the cloud. An empty local timetable takes the cloud one.
  @override
  Future<void> pullFromCloud() async {
    // Timetable
    final remoteTimetables = await _cloud.pullAll(_timetableTable);
    if (remoteTimetables.isNotEmpty && _timetable.cells.isEmpty) {
      try {
        _timetable = Timetable.fromMap(remoteTimetables.first);
        _timetableChanges.add(_timetable);
        await _db.upsert(_timetableTable, _timetableId, _timetable.toMap());
      } catch (_) {}
    } else if (remoteTimetables.isEmpty && _timetable.cells.isNotEmpty) {
      unawaited(
        _cloud.push(_timetableTable, _timetableId, _timetable.toMap()),
      );
    }

    // Homework
    final remote = await _cloud.pullAll(_homeworkTable);
    final localIds = _homeworks.map((homework) => homework.id).toSet();
    final remoteIds = <String>{};
    final merged = List<Homework>.of(_homeworks);
    var changed = false;

    for (final map in remote) {
      try {
        final homework = Homework.fromMap(map);
        remoteIds.add(homework.id);
        if (!localIds.contains(homework.id)) {
          merged.add(homework);
          await _db.upsert(_homeworkTable, homework.id, homework.toMap());
          changed = true;
        }
      } catch (_) {}
    }

    if (changed) {
      _homeworks = merged;
      _homeworkChanges.add(List<Homework>.unmodifiable(_homeworks));
    }

    for (final homework in _homeworks) {
      if (!remoteIds.contains(homework.id)) {
        unawaited(_cloud.push(_homeworkTable, homework.id, homework.toMap()));
      }
    }
  }
}