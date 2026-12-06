import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// The app's SQLite database (one file on the device: brainybee.db).
///
/// Every table has the same simple shape:
///   seq  - automatic number, keeps the insertion order
///   id   - the item's own id (unique)
///   data - the item as JSON text (what each model's toMap() produces)
///
/// The repositories (habits, studies, timer) use this class and never write
/// SQL themselves.
class AppDatabase {
  AppDatabase._(this._db);

  static const String habits = 'habits';
  static const String homeworks = 'homeworks';
  static const String timetable = 'timetable';
  static const String sessions = 'focus_sessions';

  static const List<String> _tables = [habits, homeworks, timetable, sessions];

  final Database _db;

  /// Opens (and creates on the first launch) the database file.
  static Future<AppDatabase> open() async {
    final path = p.join(await getDatabasesPath(), 'brainybee.db');
    final db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        for (final table in _tables) {
          await db.execute(
            'CREATE TABLE $table ('
            'seq INTEGER PRIMARY KEY AUTOINCREMENT, '
            'id TEXT NOT NULL UNIQUE, '
            'data TEXT NOT NULL)',
          );
        }
      },
    );
    return AppDatabase._(db);
  }

  /// All items of a table, oldest first. A damaged row is skipped.
  Future<List<Map<String, dynamic>>> readAll(String table) async {
    final rows = await _db.query(table, orderBy: 'seq ASC');
    final items = <Map<String, dynamic>>[];
    for (final row in rows) {
      try {
        items.add(
          Map<String, dynamic>.from(jsonDecode(row['data'] as String) as Map),
        );
      } catch (_) {
        // Skip this one damaged row.
      }
    }
    return items;
  }

  /// Inserts the item, or replaces it if the id already exists (the item keeps
  /// its place in the order).
  Future<void> upsert(String table, String id, Map<String, dynamic> map) async {
    final json = jsonEncode(map);
    final updated = await _db.update(
      table,
      {'data': json},
      where: 'id = ?',
      whereArgs: [id],
    );
    if (updated == 0) {
      await _db.insert(table, {'id': id, 'data': json});
    }
  }

  Future<void> delete(String table, String id) async {
    await _db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  Future<bool> isEmpty(String table) async {
    final count = Sqflite.firstIntValue(
      await _db.rawQuery('SELECT COUNT(*) FROM $table'),
    );
    return (count ?? 0) == 0;
  }

  /// One-time move of the OLD shared_preferences data (a JSON list) into a
  /// table. Does nothing if the table already has data.
  Future<void> importLegacyList(String table, String? raw) async {
    if (raw == null || !await isEmpty(table)) return;
    try {
      for (final item in jsonDecode(raw) as List<dynamic>) {
        try {
          final map = Map<String, dynamic>.from(item as Map);
          await upsert(table, map['id'] as String, map);
        } catch (_) {
          // Skip this one damaged item.
        }
      }
    } catch (e) {
      debugPrint('Legacy import failed for $table: $e');
    }
  }

  /// Same, for the old single JSON object (the timetable).
  Future<void> importLegacyMap(String table, String id, String? raw) async {
    if (raw == null || !await isEmpty(table)) return;
    try {
      await upsert(
        table,
        id,
        Map<String, dynamic>.from(jsonDecode(raw) as Map),
      );
    } catch (e) {
      debugPrint('Legacy import failed for $table: $e');
    }
  }
}