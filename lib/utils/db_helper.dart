import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await initDb();
    return _db!;
  }

  static Future<Database> initDb() async {
    String path = join(await getDatabasesPath(), "notes.db");
    return await openDatabase(
      path,
      version: 5,
      onCreate: (db, version) async {
        await db.execute(
            "CREATE TABLE notes(id INTEGER PRIMARY KEY AUTOINCREMENT, note TEXT, date TEXT, isDone INTEGER, reminderTime TEXT)");
        await db.execute(
            "CREATE TABLE bible_verses(id INTEGER PRIMARY KEY AUTOINCREMENT, reference TEXT, geez TEXT, amharic TEXT, english TEXT)");
        await db.execute(
            "CREATE TABLE heroes(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, title TEXT, description TEXT, fact TEXT, details TEXT)");
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE notes ADD COLUMN reminderTime TEXT");
        }
        if (oldVersion < 3) {
          await db.execute(
            "CREATE TABLE bible_verses(id INTEGER PRIMARY KEY AUTOINCREMENT, reference TEXT, geez TEXT, amharic TEXT, english TEXT)");
        }
        if (oldVersion < 4) {
          await db.execute(
            "CREATE TABLE heroes(id INTEGER PRIMARY KEY AUTOINCREMENT, name TEXT, title TEXT, description TEXT, fact TEXT)");
        }
        if (oldVersion < 5) {
          await db.execute("ALTER TABLE heroes ADD COLUMN details TEXT");
        }
      },
    );
  }

  static Future<int> updateNote(int id, String note, {DateTime? reminderTime}) async {
    Database dbClient = await database;
    return await dbClient.update(
      "notes",
      {
        'note': note,
        'reminderTime': reminderTime?.toIso8601String(),
      },
      where: "id = ?",
      whereArgs: [id],
    );
  }

  static Future<int> insertVerse(Map<String, dynamic> verse) async {
    Database dbClient = await database;
    return await dbClient.insert("bible_verses", verse);
  }

  static Future<List<Map<String, dynamic>>> getAllVerses() async {
    Database dbClient = await database;
    return await dbClient.query("bible_verses");
  }

  static Future<int> getVerseCount() async {
    Database dbClient = await database;
    final results = await dbClient.rawQuery("SELECT COUNT(*) FROM bible_verses");
    return Sqflite.firstIntValue(results) ?? 0;
  }

  static Future<int> insertNote(Map<String, dynamic> note) async {
    Database dbClient = await database;
    return await dbClient.insert("notes", note);
  }

  static Future<List<Map<String, dynamic>>> getNotesByDate(String date) async {
    Database dbClient = await database;
    return await dbClient.query("notes", where: "date = ?", whereArgs: [date]);
  }

  static Future<List<Map<String, dynamic>>> getAllNotes() async {
    Database dbClient = await database;
    return await dbClient.query("notes", orderBy: "date DESC");
  }

  static Future<int> updateNoteStatus(int id, int isDone) async {
    Database dbClient = await database;
    return await dbClient.update(
      "notes",
      {'isDone': isDone},
      where: "id = ?",
      whereArgs: [id],
    );
  }

  static Future<int> deleteNote(int id) async {
    Database dbClient = await database;
    return await dbClient.delete("notes", where: "id = ?", whereArgs: [id]);
  }

  // --- Hero Feed (Sinksar) Methods ---
  static Future<int> insertHero(Map<String, dynamic> hero) async {
    Database dbClient = await database;
    return await dbClient.insert("heroes", hero);
  }

  static Future<List<Map<String, dynamic>>> getAllHeroes() async {
    Database dbClient = await database;
    return await dbClient.query("heroes");
  }

  static Future<int> getHeroCount() async {
    Database dbClient = await database;
    final results = await dbClient.rawQuery("SELECT COUNT(*) FROM heroes");
    return Sqflite.firstIntValue(results) ?? 0;
  }
}
