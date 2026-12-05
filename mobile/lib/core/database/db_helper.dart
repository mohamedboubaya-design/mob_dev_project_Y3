import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/auth/data/repositories/user_db.dart';
import '../../features/favorites/data/repositories/favorite_db.dart';
import '../../features/providers/data/repositories/provider_db.dart';
import '../../features/requests/data/repositories/request_db.dart';
import '../../features/reviews/data/repositories/review_db.dart';

class DBHelper {
  DBHelper._internal();
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;
  static DBHelper get instance => _instance;

  static const String _databaseName = 'fixy.db';
  static const int _databaseVersion = 1;

  static Database? _database;
  static Future<Database>? _opening;

  static const List<String> sqlTables = [
    UserDB.sqlTable,
    ProviderDB.sqlTable,
    RequestDB.sqlTable,
    ReviewDB.sqlTable,
    FavoriteDB.sqlTable,
  ];

  Future<Database> get database => getDatabase();

  static Future<Database> getDatabase() async {
    if (_database != null && _database!.isOpen) {
      return _database!;
    }
    if (_opening != null) {
      return _opening!;
    }
    _opening = _initDatabase();
    try {
      _database = await _opening!;
      return _database!;
    } finally {
      _opening = null;
    }
  }

  static Future<Database> _initDatabase() async {
    final dbPath = join(await getDatabasesPath(), _databaseName);
    return openDatabase(
      dbPath,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  @visibleForTesting
  static Future<Database> openTestDatabase() async {
    await closeDatabase();
    _database = await openDatabase(
      inMemoryDatabasePath,
      version: _databaseVersion,
      singleInstance: false,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
    return _database!;
  }

  static Future<void> closeDatabase() async {
    final db = _database;
    _database = null;
    _opening = null;
    if (db != null && db.isOpen) {
      await db.close();
    }
  }

  static Future<void> _onCreate(Database db, int version) async {
    for (final sql in sqlTables) {
      await db.execute(sql);
    }
  }

  static Future<void> _onUpgrade(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    // Incremental migration template: never DROP TABLE in onUpgrade.
    // Bump _databaseVersion by 1 per release and apply ALTER TABLE steps:
    //
    // if (oldVersion < 2) {
    //   await db.execute('ALTER TABLE requests ADD COLUMN notes TEXT');
    // }
    // if (oldVersion < 3) {
    //   await db.execute('ALTER TABLE providers ADD COLUMN badge TEXT');
    // }
  }
}
