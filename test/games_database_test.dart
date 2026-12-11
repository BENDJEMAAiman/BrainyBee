import 'package:sqflite/sqflite.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:mobile_app_project/BrainyBee/game/data/games_database.dart';

void main() {
  late Database database;
  late GamesDatabase gamesDatabase;

  setUp(() async {
    sqfliteFfiInit();
    database = await databaseFactoryFfi.openDatabase(
      inMemoryDatabasePath,
    );

    await database.execute('''
      CREATE TABLE game_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        game_name TEXT NOT NULL,
        difficulty TEXT NOT NULL,
        score INTEGER NOT NULL,
        moves INTEGER NOT NULL,
        mistakes INTEGER NOT NULL,
        elapsed_seconds INTEGER NOT NULL,
        played_at TEXT NOT NULL
      )
    ''');

    gamesDatabase = GamesDatabase.forTesting(database);
  });

  tearDown(() async {
    await database.close();
  });

  test('Save and retrieve a game result', () async {
    await gamesDatabase.saveResult({
      'game_name': 'Flip Match',
      'difficulty': 'Easy',
      'score': 100,
      'moves': 8,
      'mistakes': 0,
      'elapsed_seconds': 45,
      'played_at': DateTime.now().toIso8601String(),
    });

    final results = await gamesDatabase.getResults();

    expect(results.length, 1);
    expect(results.first['game_name'], 'Flip Match');
    expect(results.first['score'], 100);
  });

  test('Delete a game result', () async {
    final id = await gamesDatabase.saveResult({
      'game_name': 'Sudoku',
      'difficulty': 'Easy',
      'score': 80,
      'moves': 20,
      'mistakes': 2,
      'elapsed_seconds': 120,
      'played_at': DateTime.now().toIso8601String(),
    });

    await gamesDatabase.deleteResult(id);

    final results = await gamesDatabase.getResults();

    expect(results, isEmpty);
  });
}
