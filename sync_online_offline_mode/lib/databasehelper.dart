import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

// database sqflite
class SqfliteDatabaseHelper {
  SqfliteDatabaseHelper.internal();
  static final SqfliteDatabaseHelper instance =
      new SqfliteDatabaseHelper.internal();
  factory SqfliteDatabaseHelper() => instance;

  static final todoTable = 'info';
  static final _version = 1;

  static Database? _db;

  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    }
    _db = await initDb();
    return _db!;
  }

  Future<Database> initDb() async {
    Directory directory = await getApplicationDocumentsDirectory();
    String dbPath = join(directory.path, 'info.db');
    print(dbPath);
    var openDb = await openDatabase(dbPath, version: _version,
        onCreate: (Database db, int version) async {
      await db.execute("""
        CREATE TABLE $todoTable (
          id INTEGER PRIMARY KEY,
          name VARCHAR(255),
          email VARCHAR(255),
          gender VARCHAR(255), 
          is_sync INTEGER
          )""");
    }, onUpgrade: (Database db, int oldversion, int newversion) async {
      if (oldversion < newversion) {
        print("Version Upgrade");
      }
    });
    print('db initialize');
    return openDb;
  }
}
