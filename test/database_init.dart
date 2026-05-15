import 'dart:async';
import 'package:flutterbloc_noteapp/data/database_provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';


class DBTest {
  //static const _databaseName = "memo_culture";
  static Database? _instance;
  static Future<Database> get instance async =>
      _instance ??= await initializeTestDatabase();

  static Future<Database> initializeTestDatabase() async {
    sqfliteFfiInit();
    var databaseFactory = databaseFactoryFfi;
    _instance = await databaseFactory.openDatabase(
      inMemoryDatabasePath);

    await _instance!.execute(DatabaseProvider.createDomainsTable);
    await _instance!.execute(DatabaseProvider.createMemosTable);
    //await _instance!.execute(DatabaseProvider.insertInitialDomains);
    //await _instance!.execute(DatabaseProvider.insertInitialMemos);

    return _instance!;
  }

  static Future<void> close() async {
    await _instance?.close();
    _instance = null;
  }
} 