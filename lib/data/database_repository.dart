import 'dart:async';
import 'database_provider.dart';

class DatabaseRepository {
  final _controller = StreamController<void>.broadcast();

  Stream<void> get onDatabaseChanged => _controller.stream;

  Future<void> reset() async {
    await DatabaseProvider.reset();
    _controller.add(null); // 🔥 notifie tout le monde
  }

    Future<void> insertData() async {
    await DatabaseProvider.insertData();
    _controller.add(null); // 🔥 notifie tout le monde
  }

}
