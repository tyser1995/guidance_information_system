import 'package:drift/drift.dart';
import 'students_table.dart';

class CumulativeRecordsTable extends Table {
  @override
  String get tableName => 'cumulative_records';

  TextColumn get id => text()();
  TextColumn get studentId =>
      text().unique().references(StudentsTable, #id, onDelete: KeyAction.cascade)();
  DateTimeColumn get submittedAt => dateTime().nullable()();
  TextColumn get submittedTo => text().nullable()();
  BoolColumn get isComplete => boolean().withDefault(const Constant(false))();
  TextColumn get missingFields => text().nullable()();
  TextColumn get notes => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
