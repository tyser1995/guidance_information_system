import 'package:drift/drift.dart';
import 'package:drift/web.dart';

QueryExecutor openConnection() {
  return WebDatabase.withStorage(
    DriftWebStorage.indexedDb('gis_database', migrateFromLocalStorage: false),
  );
}
