
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class GamesDatabase {
  static final GamesDatabase instance = GamesDatabase._init();

  Database? _database;

  GamesDatabase._init();

  // Constructor used for testing with an in-memory database.
  GamesDatabase.forTesting(Database database) {
    _database = database;
  }

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('games.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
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
  }

  Future<int> saveResult(Map<String, dynamic> result) async {
    final db = await database;

    return db.insert('game_results', result);
  }

  Future<List<Map<String, dynamic>>> getResults() async {
    final db = await database;

    return db.query(
      'game_results',
      orderBy: 'played_at DESC',
    );
  }

  Future<int> deleteResult(int id) async {
    final db = await database;

    return db.delete(
      'game_results',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
