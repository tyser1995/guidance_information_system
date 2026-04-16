import 'package:drift/drift.dart';
import 'students_table.dart';

class AcademicRecordsTable extends Table {
  @override
  String get tableName => 'academic_records';

  TextColumn get id => text()();
  TextColumn get studentId =>
      text().references(StudentsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get schoolYear => text()();
  TextColumn get semester => text()();
  TextColumn get yearLevel => text()();
  RealColumn get gwa => real().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('regular'))();
  BoolColumn get isProbationary =>
      boolean().withDefault(const Constant(false))();
  IntColumn get unitsEnrolled => integer().withDefault(const Constant(0))();
  IntColumn get unitsPassed => integer().withDefault(const Constant(0))();
  TextColumn get remarks => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
