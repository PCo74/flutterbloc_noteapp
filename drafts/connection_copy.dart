import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/services.dart' show rootBundle;


class DatabaseHelper {

  final databaseName = "memo_culture";

  Future<Database> initDatabase() async {
    
    final databasePath = await getApplicationDocumentsDirectory();
    final path = join(databasePath.path, "$databaseName.db");
    // ignore: avoid_print
    print(path);
    final scriptSql = await rootBundle.loadString('assets/$databaseName.sql');
    
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        //Tables to execute
        await db.execute(scriptSql);
      },
    );
  }
}
