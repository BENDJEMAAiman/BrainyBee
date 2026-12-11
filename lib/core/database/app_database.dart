import 'dart:convert';

import 'package:mobile_app_project/core/database/local_store.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

/// The SQLite version of [LocalStore] (one file on the device: brainybee.db).
///
/// Every table has the same simple shape:
///   seq  - automatic number, keeps the insertion order
///   id   - the item's own id (unique)
///   data - the item as JSON text (what each model's toMap() produces)
class AppDatabase extends LocalStore {
  AppDatabase._(this._db);

  static const List<String> _tables = [
    Tables.habits,
    Tables.homeworks,
    Tables.timetable,
    Tables.sessions,
  ];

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

  @override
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

  @override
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

  @override
  Future<void> delete(String table, String id) async {
    await _db.delete(table, where: 'id = ?', whereArgs: [id]);
  }

  @override
  Future<bool> isEmpty(String table) async {
    final count = Sqflite.firstIntValue(
      await _db.rawQuery('SELECT COUNT(*) FROM $table'),
    );
    return (count ?? 0) == 0;
  }
}