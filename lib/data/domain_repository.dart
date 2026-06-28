import 'package:sqflite/sqflite.dart';
import 'repository.dart';
import '../models/domain.dart';

class DomainRepository extends Repository<Domain> {
  DomainRepository({required Database db})
    : super(instance: db, tablename: 'domains', fromMap: Domain.fromMap, fieldUnique: Domain.fieldUnique);

  /*Future<bool> import(List<Domain> domains) async {
    final batch = instance.batch();
    for (var domain in domains) {
      Domain? result = await getItem("name", domain.name);
      if (result != null) {
        if (result.id != domain.id) {
          throw Exception("Duplicate name: ${domain.name}");
        }
        continue;
      }
      batch.insert(tablename, domain.toMap());
      if (kDebugMode) {
        print("insert($tablename, domain.toMap()");
      }
    }
    batch.commit();
    return true;
  }*/
  /*
  Future<int> import(List<Domain> domains) async {
    //int count = 0;
    final batch = instance.batch();
    for (var domain in domains) {
      Domain? result = await getItem("name", domain.name);
      if (result != null) {
        if (result.id != domain.id) {
          throw Exception("Duplicate name: ${domain.name}");
        }
        continue;
      }
      batch.insert(tablename, domain.toMap());
      //count++;
      if (kDebugMode) {
        print("insert($tablename, domain.toMap()");
      }
    }
    List<Object?> list = await batch.commit();
    return list.length;
  }*/

}