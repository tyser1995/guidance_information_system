import 'package:drift/drift.dart';
import 'students_table.dart';

class CounselingSessionsTable extends Table {
  @override
  String get tableName => 'counseling_sessions';

  TextColumn get id => text()();
  TextColumn get studentId =>
      text().references(StudentsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get counselorId => text()();
  TextColumn get sessionType => text()();
  TextColumn get concern => text()();
  TextColumn get sessionDate => text()();
  TextColumn get startTime => text().nullable()();
  TextColumn get endTime => text().nullable()();
  TextColumn get status =>
      text().withDefault(const Constant('scheduled'))();
  TextColumn get notes => text().nullable()();
  TextColumn get interventions => text().nullable()();
  TextColumn get recommendations => text().nullable()();
  BoolColumn get requiresFollowUp =>
      boolean().withDefault(const Constant(false))();
  TextColumn get followUpDate => text().nullable()();
  IntColumn get sessionNumber => integer().withDefault(const Constant(1))();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
