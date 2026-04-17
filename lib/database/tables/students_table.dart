import 'package:drift/drift.dart';

class StudentsTable extends Table {
  @override
  String get tableName => 'students';

  TextColumn get id => text()();
  TextColumn get studentId => text().unique()();
  TextColumn get firstName => text()();
  TextColumn get middleName => text().nullable()();
  TextColumn get lastName => text()();
  TextColumn get suffix => text().nullable()();
  TextColumn get gender => text()();
  DateTimeColumn get birthDate => dateTime().nullable()();
  TextColumn get birthPlace => text().nullable()();
  TextColumn get address => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get email => text().nullable()();
  TextColumn get religion => text().nullable()();
  TextColumn get nationality => text().withDefault(const Constant('Filipino'))();
  TextColumn get college => text()();
  TextColumn get course => text()();
  TextColumn get yearLevel => text()();
  TextColumn get studentType => text()();
  TextColumn get status => text().withDefault(const Constant('active'))();

  // Family background
  TextColumn get fatherName => text().nullable()();
  TextColumn get fatherOccupation => text().nullable()();
  TextColumn get motherName => text().nullable()();
  TextColumn get motherOccupation => text().nullable()();
  TextColumn get parentAddress => text().nullable()();
  TextColumn get parentPhone => text().nullable()();

  // Emergency contact
  TextColumn get emergencyContact => text().nullable()();
  TextColumn get emergencyRelation => text().nullable()();
  TextColumn get emergencyPhone => text().nullable()();

  TextColumn get profileImageUrl => text().nullable()();

  // Record status
  BoolColumn get hasCumulativeRecord =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get hasPsychTest =>
      boolean().withDefault(const Constant(false))();
  TextColumn get counselorId => text().nullable()();
  TextColumn get remarks => text().nullable()();
  DateTimeColumn get enrolledAt => dateTime().nullable()();
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get updatedAt =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}
