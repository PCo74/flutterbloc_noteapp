import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/services.dart' show rootBundle;

/// A helper class to manage the SQLite database connection and initialization.
/// https://marcelobarce.wordpress.com/2024/06/14/flutter-implementing-a-sqlite-database/
class DatabaseHelper {
  static const _databaseName = "memo_culture";
  static const _databaseVersion = 1;

  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();
  static Database? _database;

  DatabaseHelper._privateConstructor();

  Future<Database> get database async => _database ??= await _initDatabase();

  Future<Database> _initDatabase() async {
    String databasesPath = await getDatabasesPath();
    String path = join(databasesPath, "$_databaseName.db");
    final scriptSql = await rootBundle.loadString('assets/$_databaseName.sql');
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await db.execute(scriptSql);
      },
    );
  }
}
