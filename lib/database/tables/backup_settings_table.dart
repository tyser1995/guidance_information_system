import 'package:drift/drift.dart';

class BackupSettingsTable extends Table {
  @override
  String get tableName => 'backup_settings';

  TextColumn get id => text()();
  TextColumn get schedule => text()();
  TextColumn get backupTime =>
      text().withDefault(const Constant('02:00'))();
  IntColumn get retentionDays =>
      integer().withDefault(const Constant(30))();
  TextColumn get backupPath => text().nullable()();
  DateTimeColumn get lastBackupAt => dateTime().nullable()();
  TextColumn get lastBackupFile => text().nullable()();
  BoolColumn get lastBackupSuccess =>
      boolean().withDefault(const Constant(false))();
  TextColumn get lastBackupError => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
