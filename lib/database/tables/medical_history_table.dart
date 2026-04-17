import 'package:drift/drift.dart';

import 'students_table.dart';

class MedicalHistoryTable extends Table {
  @override
  String get tableName => 'medical_history';

  TextColumn get id => text()();
  TextColumn get studentId =>
      text().references(StudentsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get illnesses => text().nullable()();
  TextColumn get medications => text().nullable()();
  TextColumn get allergies => text().nullable()();
  TextColumn get conditions => text().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
