import 'dart:async';

import 'package:mobile_app_project/BrainyBee/routines/timer/data/timer_repository.dart';
import 'package:mobile_app_project/BrainyBee/routines/timer/model/focus_session_model.dart';
import 'package:mobile_app_project/core/cloud/remote_store.dart';
import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Finished focus sessions stored in SQLite, with a copy sent to Firestore.
class SqliteTimerRepository implements TimerRepository, CloudSyncable {
  SqliteTimerRepository._(this._db, this._cloud, this._sessions);

  /// Call once at startup. Also moves the history saved by the old
  /// shared_preferences version into the database (only the first time).
  static Future<SqliteTimerRepository> create({
    required LocalStore db,
    required RemoteStore cloud,
    required SharedPreferences prefs,
  }) async {
    await db.importLegacyList(_table, prefs.getString(_legacyKey));

    final sessions = <FocusSession>[];
    for (final map in await db.readAll(_table)) {
      try {
        sessions.add(FocusSession.fromMap(map));
      } catch (_) {
        // Skip a damaged session.
      }
    }
    return SqliteTimerRepository._(db, cloud, sessions);
  }

  static const String _table = Tables.sessions;
  static const String _legacyKey = 'focus_sessions_v1';

  final LocalStore _db;
  final RemoteStore _cloud;
  final StreamController<List<FocusSession>> _changes =
      StreamController<List<FocusSession>>.broadcast();
  List<FocusSession> _sessions;

  @override
  Stream<List<FocusSession>> watchSessions() async* {
    yield List<FocusSession>.unmodifiable(_sessions);
    yield* _changes.stream;
  }

  @override
  Future<void> saveSession(FocusSession session) async {
    _sessions = [..._sessions, session];
    _changes.add(List<FocusSession>.unmodifiable(_sessions));

    await _db.upsert(_table, session.id, session.toMap());
    unawaited(_cloud.push(_table, session.id, session.toMap()));
  }

  @override
  String generateId() => DateTime.now().microsecondsSinceEpoch.toString();

  /// Called after sign-in: cloud-only sessions are added here, local-only
  /// sessions are sent to the cloud.
  @override
  Future<void> pullFromCloud() async {
    final remote = await _cloud.pullAll(_table);
    final localIds = _sessions.map((session) => session.id).toSet();
    final remoteIds = <String>{};
    final merged = List<FocusSession>.of(_sessions);
    var changed = false;

    for (final map in remote) {
      try {
        final session = FocusSession.fromMap(map);
        remoteIds.add(session.id);
        if (!localIds.contains(session.id)) {
          merged.add(session);
          await _db.upsert(_table, session.id, session.toMap());
          changed = true;
        }
      } catch (_) {}
    }

    if (changed) {
      _sessions = merged;
      _changes.add(List<FocusSession>.unmodifiable(_sessions));
    }

    for (final session in _sessions) {
      if (!remoteIds.contains(session.id)) {
        unawaited(_cloud.push(_table, session.id, session.toMap()));
      }
    }
  }
}