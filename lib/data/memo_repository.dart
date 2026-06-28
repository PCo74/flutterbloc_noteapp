import 'package:flutterbloc_noteapp/models/memo.dart';
import 'package:sqflite/sqflite.dart';
import 'repository.dart';
//import '../models/memo.dart';

class MemoRepository extends Repository<Memo> {
  MemoRepository({required Database db})
    : super(instance: db, tablename: 'memos', fromMap: Memo.fromMap, fieldUnique: Memo.fieldUnique);

  /*Future<bool> import(List<Memo> memos) async {
    final batch = instance.batch();
    for (var memo in memos) {
      Memo? result = await getItem("title", memo.title);
      if (result != null) {
        if (result.id != memo.id) {
          Exception("Duplicate name: ${memo.title}");
        }
        continue;
      }
      //batch.insert(tablename, memo.toMap());
      // ignore: avoid_print
      print("insert($tablename, memo.toMap()");
    }
    batch.commit();
    return true;
  }*/
}
