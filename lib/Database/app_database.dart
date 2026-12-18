
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class AppDatabase {
  static Database? _database;

  static Future<Database> get database async {
    if (_database != null) return _database!;

    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tilawati_quest.db');

    _database = await openDatabase(
      path,
      version: 2,

      // MEMBUAT DATABASE BARU
      onCreate: (db, version) async {
        // Tabel pengguna
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            class_name TEXT,
            xp INTEGER DEFAULT 0,
            level INTEGER DEFAULT 1,
            photo_path TEXT
          )
        ''');

        // Tabel materi
        await db.execute('''
          CREATE TABLE materials (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            title TEXT NOT NULL,
            description TEXT,
            content TEXT,
            level INTEGER DEFAULT 1
          )
        ''');

        // Tabel soal
        await db.execute('''
          CREATE TABLE questions (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            material_id INTEGER,
            question TEXT NOT NULL,
            option_a TEXT,
            option_b TEXT,
            option_c TEXT,
            option_d TEXT,
            correct_answer TEXT NOT NULL
          )
        ''');

        // Tabel hasil ujian
        await db.execute('''
          CREATE TABLE results (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            user_id INTEGER,
            exam_type TEXT,
            score INTEGER,
            total_questions INTEGER,
            created_at TEXT
          )
        ''');

        // Pengguna awal
        await db.insert('users', {
          'name': 'Siswa Tilawati',
          'class_name': 'Kelas 1',
          'xp': 0,
          'level': 1,
        });

        // Materi awal
        final batch = db.batch();

        batch.insert('materials', {
          'title': 'Pengenalan Huruf Hijaiyah',
          'description': 'Mengenal huruf-huruf hijaiyah.',
          'content': 'Pelajari bentuk dan nama huruf hijaiyah.',
          'level': 1,
        });

        batch.insert('materials', {
          'title': 'Harakat',
          'description': 'Mempelajari tanda baca dalam Al-Quran.',
          'content': 'Mengenal fathah, kasrah, dan dhammah.',
          'level': 1,
        });

        batch.insert('materials', {
          'title': 'Bacaan Panjang',
          'description': 'Pengenalan bacaan mad.',
          'content': 'Mempelajari dasar-dasar bacaan panjang.',
          'level': 2,
        });

        await batch.commit(noResult: true);
      },

      // MEMPERBARUI DATABASE LAMA
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE users ADD COLUMN photo_path TEXT',
          );
        }
      },
    );

    return _database!;
  }

  // MENGGANTI NAMA SISWA
  static Future<void> updateUserName(String name) async {
    final db = await database;

    final users = await db.query(
      'users',
      limit: 1,
    );

    if (users.isEmpty) return;

    await db.update(
      'users',
      {'name': name},
      where: 'id = ?',
      whereArgs: [users.first['id']],
    );
  }

  // MENYIMPAN FOTO PROFIL
  static Future<void> updateUserPhoto(String photoPath) async {
    final db = await database;

    await db.update(
      'users',
      {'photo_path': photoPath},
      where: 'id = ?',
      whereArgs: [1],
    );
  }

  // MENGAMBIL MATERI
  static Future<List<Map<String, dynamic>>> getMaterials() async {
    final db = await database;

    return await db.query(
      'materials',
      orderBy: 'level ASC, id ASC',
    );
  }

  // MENGAMBIL DATA SISWA
  static Future<Map<String, dynamic>?> getUser() async {
    final db = await database;
    final users = await db.query('users', limit: 1);

    if (users.isEmpty) return null;

    return users.first;
  }

  // BANK SOAL AWAL
  static Future<void> seedQuestions() async {
    final db = await database;

    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM questions'),
    ) ?? 0;

    if (count > 0) return;

    final questions = [
      {
        'material_id': 1,
        'question': 'Ada berapa huruf hijaiyah yang umum dikenal?',
        'option_a': '28 huruf',
        'option_b': '20 huruf',
        'option_c': '15 huruf',
        'option_d': '30 huruf',
        'correct_answer': 'A',
      },
      {
        'material_id': 1,
        'question': 'Apa nama huruf ا?',
        'option_a': 'Ba',
        'option_b': 'Alif',
        'option_c': 'Ta',
        'option_d': 'Jim',
        'correct_answer': 'B',
      },
      {
        'material_id': 1,
        'question': 'Apa nama huruf ب?',
        'option_a': 'Alif',
        'option_b': 'Ta',
        'option_c': 'Ba',
        'option_d': 'Tsa',
        'correct_answer': 'C',
      },
      {
        'material_id': 2,
        'question': 'Apa nama harakat yang berbunyi "a"?',
        'option_a': 'Kasrah',
        'option_b': 'Dhammah',
        'option_c': 'Sukun',
        'option_d': 'Fathah',
        'correct_answer': 'D',
      },
      {
        'material_id': 2,
        'question': 'Kasrah menghasilkan bunyi vokal apa?',
        'option_a': 'I',
        'option_b': 'A',
        'option_c': 'U',
        'option_d': 'O',
        'correct_answer': 'A',
      },
      {
        'material_id': 2,
        'question': 'Dhammah menghasilkan bunyi vokal apa?',
        'option_a': 'A',
        'option_b': 'U',
        'option_c': 'I',
        'option_d': 'E',
        'correct_answer': 'B',
      },
      {
        'material_id': 3,
        'question': 'Apa yang dimaksud dengan mad?',
        'option_a': 'Bacaan dengung',
        'option_b': 'Bacaan pendek',
        'option_c': 'Bacaan panjang',
        'option_d': 'Bacaan berhenti',
        'correct_answer': 'C',
      },
      {
        'material_id': 3,
        'question': 'Mad Thabi’i umumnya dibaca sepanjang berapa harakat?',
        'option_a': '1 harakat',
        'option_b': '2 harakat',
        'option_c': '4 harakat',
        'option_d': '6 harakat',
        'correct_answer': 'B',
      },
    ];

    final batch = db.batch();

    for (final question in questions) {
      batch.insert('questions', question);
    }

    await batch.commit(noResult: true);
  }

  // MENGAMBIL BANK SOAL
  static Future<List<Map<String, dynamic>>> getQuestions() async {
    await seedQuestions();

    final db = await database;

    return db.query(
      'questions',
      orderBy: 'id ASC',
    );
  }

  // MENAMBAHKAN XP SISWA
  static Future<void> addXp(int points) async {
    final db = await database;

    final users = await db.query('users', limit: 1);

    if (users.isEmpty) return;

    final user = users.first;
    final currentXp = (user['xp'] as int?) ?? 0;
    final newXp = currentXp + points;

    final newLevel = (newXp ~/ 100) + 1;

    await db.update(
      'users',
      {
        'xp': newXp,
        'level': newLevel,
      },
      where: 'id = ?',
      whereArgs: [user['id']],
    );
  }

  // MENYIMPAN HASIL UJIAN
  static Future<void> saveResult({
    required String examType,
    required int score,
    required int totalQuestions,
  }) async {
    final db = await database;

    final users = await db.query('users', limit: 1);

    if (users.isEmpty) return;

    final userId = users.first['id'] as int;

    await db.insert('results', {
      'user_id': userId,
      'exam_type': examType,
      'score': score,
      'total_questions': totalQuestions,
      'created_at': DateTime.now().toIso8601String(),
    });

    await addXp((score ~/ 10) * 2);
  }

  // RIWAYAT NILAI
  static Future<List<Map<String, dynamic>>> getResults() async {
    final db = await database;

    return db.query(
      'results',
      orderBy: 'id DESC',
    );
  }
}
