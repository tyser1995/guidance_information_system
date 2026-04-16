import 'package:drift/drift.dart';
import 'students_table.dart';

class PsychologicalTestsTable extends Table {
  @override
  String get tableName => 'psychological_tests';

  TextColumn get id => text()();
  TextColumn get studentId =>
      text().references(StudentsTable, #id, onDelete: KeyAction.cascade)();
  TextColumn get testType => text()();
  TextColumn get schoolYear => text()();
  TextColumn get semester => text()();
  TextColumn get status =>
      text().withDefault(const Constant('pending'))();
  DateTimeColumn get testDate => dateTime().nullable()();
  DateTimeColumn get interpretedAt => dateTime().nullable()();

  // Raw scores per category (stored as JSON string for flexibility)
  TextColumn get rawScores => text().nullable()();

  // CAS result categories
  TextColumn get anxietyLevel => text().nullable()();
  TextColumn get depressionLevel => text().nullable()();
  TextColumn get stressLevel => text().nullable()();
  TextColumn get selfEsteemLevel => text().nullable()();

  // Computed scores
  RealColumn get totalScore => real().nullable()();
  TextColumn get overallInterpretation => text().nullable()();
  TextColumn get casScale => text().nullable()();
  BoolColumn get needsCounseling =>
      boolean().withDefault(const Constant(false))();

  TextColumn get administeredBy => text().nullable()();
  TextColumn get interpretedBy => text().nullable()();
  TextColumn get remarks => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
