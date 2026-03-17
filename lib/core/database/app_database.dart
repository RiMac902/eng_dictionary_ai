import 'package:injectable/injectable.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

const String tableLocalWords = 'local_words';

@LazySingleton()
class AppDatabase {
  Database? _db;

  Future<Database> get db async {
    _db ??= await _open();
    return _db!;
  }

  Future<Database> _open() async {
    final dir = await getApplicationDocumentsDirectory();
    final path = join(dir.path, 'eng_dictionary.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (database, version) async {
        await database.execute('''
          CREATE TABLE $tableLocalWords (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            word TEXT NOT NULL,
            meaning TEXT NOT NULL,
            context TEXT NOT NULL,
            status TEXT NOT NULL DEFAULT 'Todo',
            notion_page_id TEXT NULL,
            url TEXT NULL,
            synced_at INTEGER NULL,
            created_at INTEGER NOT NULL,
            last_edited_at INTEGER NOT NULL,
            ease REAL NULL,
            interval INTEGER NULL,
            repetitions INTEGER NULL,
            last_reviewed INTEGER NULL,
            next_review INTEGER NULL
          )
        ''');
      },
      onUpgrade: (database, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await database.execute(
            'ALTER TABLE $tableLocalWords ADD COLUMN ease REAL NULL',
          );
          await database.execute(
            'ALTER TABLE $tableLocalWords ADD COLUMN interval INTEGER NULL',
          );
          await database.execute(
            'ALTER TABLE $tableLocalWords ADD COLUMN repetitions INTEGER NULL',
          );
          await database.execute(
            'ALTER TABLE $tableLocalWords ADD COLUMN last_reviewed INTEGER NULL',
          );
          await database.execute(
            'ALTER TABLE $tableLocalWords ADD COLUMN next_review INTEGER NULL',
          );
        }
      },
    );
  }
}
