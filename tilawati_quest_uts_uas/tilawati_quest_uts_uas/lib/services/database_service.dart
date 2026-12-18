import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseService {
  DatabaseService._();
  static final DatabaseService instance = DatabaseService._();
  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    _database = await openDatabase(
      join(dbPath, 'tilawati_quest.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE quiz_history(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            level INTEGER NOT NULL,
            correct INTEGER NOT NULL,
            total INTEGER NOT NULL,
            score REAL NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
    return _database!;
  }

  Future<void> saveQuizResult({
    required int level,
    required int correct,
    required int total,
  }) async {
    final db = await database;
    final score = total == 0 ? 0.0 : correct / total * 100;
    await db.insert('quiz_history', {
      'level': level,
      'correct': correct,
      'total': total,
      'score': score,
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  Future<List<Map<String, Object?>>> getQuizHistory() async {
    final db = await database;
    return db.query('quiz_history', orderBy: 'created_at DESC');
  }

  Future<void> deleteHistory(int id) async {
    final db = await database;
    await db.delete('quiz_history', where: 'id = ?', whereArgs: [id]);
  }
}
