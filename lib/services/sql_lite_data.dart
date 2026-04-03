import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqlLiteData {
  Database? _database;

  Future<Database?> get db async {
    if (_database == null) {
      _database = await initializeDb();
      return _database;
    } else {
      return _database;
    }
  }

  initializeDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'note.db');
    Database myDb = await openDatabase(path, version: 1, onCreate: onCreate);
    return myDb;
  }

  onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE "notes"(
      "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
      "title" TEXT,
      "about" TEXT
      )
  ''');
  }

  getData(String sql) async {
    Database? _data = await db;
    List<Map> response = await _data!.rawQuery(sql);
    return response;
  }

  insertData(String sql) async {
    Database? _data = await db;
    int response = await _data!.rawInsert(sql);
    return response;
  }

  updateData(String sql) async {
    Database? _data = await db;
    int response = await _data!.rawUpdate(sql);
    return response;
  }

  deleteData(String sql) async {
    Database? _data = await db;
    int response = await _data!.rawDelete(sql);
    return response;
  }
}
