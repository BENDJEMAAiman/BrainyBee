import 'dart:convert';

import 'package:flutter/foundation.dart';

/// The names of the tables (collections) used by the app. They are the same
/// for the local database and for the remote store.
class Tables {
  Tables._();

  static const String habits = 'habits';
  static const String homeworks = 'homeworks';
  static const String timetable = 'timetable';
  static const String sessions = 'focus_sessions';
}

/// WHAT the app needs from a local database. The repositories only know this
/// class, never SQLite. [AppDatabase] is the SQLite version; a test can use a
/// simple in-memory version.
abstract class LocalStore {
  /// All items of a table, oldest first.
  Future<List<Map<String, dynamic>>> readAll(String table);

  /// Inserts the item, or replaces it if the id already exists.
  Future<void> upsert(String table, String id, Map<String, dynamic> map);

  Future<void> delete(String table, String id);

  Future<bool> isEmpty(String table);

  /// One-time move of OLD shared_preferences data (a JSON list) into a table.
  /// Does nothing if the table already has data.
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