import 'package:flutterbloc_noteapp/models/base_model.dart';
import 'package:sqflite/sqflite.dart';

class Repository<T extends BaseModel> {
  //final dbProvider = DatabaseProvider.instance;
  Database instance;
  final String tablename;
  final T Function(Map<String, dynamic>) fromMap;
  final String fieldUnique;

  Repository({
    required this.instance,
    required this.tablename,
    required this.fromMap,
    required this.fieldUnique,
  });

  Future<int> add(T item) async {
    //Database instance = await DatabaseProvider.instance;
    return instance.insert(tablename, item.toMap());
  }

  Future<int> update(T item) async {
    //Database instance = await DatabaseProvider.instance;
    return instance.update(
      tablename,
      item.toMap(),
      where: "id = ?",
      whereArgs: [item.id],
    );
  }

  Future<int> delete(int id) async {
    //Database instance = await DatabaseProvider.instance;
    return instance.delete(tablename, where: "id =?", whereArgs: [id]);
  }

  Future<T> getItemById(int id) async {
    //Database instance = await DatabaseProvider.instance;
    final item = await instance.query(
      tablename,
      where: "id = ?",
      whereArgs: [id],
    );
    if (item.isNotEmpty) {
      return fromMap(item.first);
    } else {
      throw Exception("Item $id not found");
    }
  }

  Future<T?> getItem(String field, dynamic value) async {
    final item = await instance.query(
      tablename,
      where: "$field = ?",
      whereArgs: [value],
    );
    if (item.isNotEmpty) {
      return fromMap(item.first);
    } else {
      return null;
    }
  }

  Future<List<T>> getAll({int orderByIndexColumn = 2}) async {
    //Database instance = await DatabaseProvider.instance;
    final List<Map<String, Object?>> items = await instance.query(
      tablename,
      orderBy: '$orderByIndexColumn ASC',
    );
    return items.map(fromMap).toList();
  }

  Future<int> importV1(List<T> items, String fieldName) async {
    final batch = instance.batch();
    for (var item in items) {
      T? result = await getItem(fieldName, item.toMap()[fieldName]);
      if (result != null) {
        if (result.id != item.id) {
          throw Exception("Duplicate $fieldName: ${item.toMap()[fieldName]}");
        }
        continue;
      }
      batch.insert(tablename, item.toMap());
    }
    List<Object?> list = await batch.commit();
    return list.length;
  }

  Future<(int, Map<int, int>)> import(List<T> items) async {
    final List<int> newImportIds = [];
    final Map<int, int> changeIdsTo = {};
    final batch = instance.batch();
    for (var item in items) {
      T? result = await getItem(fieldUnique, item.toMap()[fieldUnique]);
      if (result != null) {
        if (result.id != item.id) {
          changeIdsTo[item.id!] = result.id!;
        }
        continue;
      }
      newImportIds.add(item.id!);
      Map<String, dynamic> newItem = item.toMap();
      newItem['id'] = null; // to avoid conflict with existing id
      batch.insert(tablename, newItem);
    }
    try {
      List<Object?> list = await batch.commit();
      int newIndexId = 0;
      for (int newId in newImportIds) {
        changeIdsTo[newId] = list[newIndexId++] as int;
      }
      return (list.length, changeIdsTo);
    } on Exception catch (e) {
      throw Exception("Error during import: ${e.toString()}");
    }
  }
}
