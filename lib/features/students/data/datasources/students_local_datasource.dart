import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'student_datasource.dart';

class StudentsFilter {
  final String? search;
  final String? college;
  final String? studentType;
  final String? status;
  final bool? hasCumulativeRecord;
  final bool? hasPsychTest;
  final int page;
  final int pageSize;

  const StudentsFilter({
    this.search,
    this.college,
    this.studentType,
    this.status,
    this.hasCumulativeRecord,
    this.hasPsychTest,
    this.page = 0,
    this.pageSize = 15,
  });
}

class StudentsLocalDataSource implements StudentDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();

  StudentsLocalDataSource(this._db);

  Future<(List<StudentsTableData>, int)> getStudents(StudentsFilter filter) async {
    // Count query
    final countQ = _db.selectOnly(_db.studentsTable)
      ..addColumns([_db.studentsTable.id.count()]);
    _applyFilters(countQ, filter);
    final total = await countQ.map((row) => row.read(_db.studentsTable.id.count()) ?? 0).getSingle();

    // Data query
    final q = _db.select(_db.studentsTable);
    _applyFiltersSelect(q, filter);
    q
      ..orderBy([
        (t) => OrderingTerm.asc(t.lastName),
        (t) => OrderingTerm.asc(t.firstName),
      ])
      ..limit(filter.pageSize, offset: filter.page * filter.pageSize);

    final rows = await q.get();
    return (rows, total);
  }

  void _applyFilters(JoinedSelectStatement q, StudentsFilter f) {
    final conditions = _buildConditions(f);
    if (conditions.isNotEmpty) {
      q.where(conditions.reduce((a, b) => a & b));
    }
  }

  void _applyFiltersSelect(SimpleSelectStatement<$StudentsTableTable, StudentsTableData> q, StudentsFilter f) {
    final conditions = _buildConditions(f);
    if (conditions.isNotEmpty) {
      q.where((t) => conditions.reduce((a, b) => a & b));
    }
  }

  List<Expression<bool>> _buildConditions(StudentsFilter f) {
    final conditions = <Expression<bool>>[];
    final t = _db.studentsTable;

    if (f.search != null && f.search!.isNotEmpty) {
      final s = '%${f.search!.toLowerCase()}%';
      conditions.add(
        t.firstName.lower().like(s) |
            t.lastName.lower().like(s) |
            t.studentId.lower().like(s) |
            t.course.lower().like(s),
      );
    }
    if (f.college != null && f.college!.isNotEmpty) {
      conditions.add(t.college.equals(f.college!));
    }
    if (f.studentType != null && f.studentType!.isNotEmpty) {
      conditions.add(t.studentType.equals(f.studentType!));
    }
    if (f.status != null && f.status!.isNotEmpty) {
      conditions.add(t.status.equals(f.status!));
    }
    if (f.hasCumulativeRecord != null) {
      conditions.add(t.hasCumulativeRecord.equals(f.hasCumulativeRecord!));
    }
    if (f.hasPsychTest != null) {
      conditions.add(t.hasPsychTest.equals(f.hasPsychTest!));
    }

    return conditions;
  }

  Future<StudentsTableData?> getStudentById(String id) async {
    return (_db.select(_db.studentsTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<StudentsTableData?> getStudentByStudentId(String studentId) async {
    return (_db.select(_db.studentsTable)
          ..where((t) => t.studentId.equals(studentId)))
        .getSingleOrNull();
  }

  Future<StudentsTableData> createStudent(StudentsTableCompanion data) async {
    final id = _uuid.v4();
    final companion = data.copyWith(
      id: Value(id),
      createdAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    );
    await _db.into(_db.studentsTable).insert(companion);
    return (await getStudentById(id))!;
  }

  Future<void> updateStudent(String id, StudentsTableCompanion data) async {
    await (_db.update(_db.studentsTable)..where((t) => t.id.equals(id)))
        .write(data.copyWith(updatedAt: Value(DateTime.now())));
  }

  Future<void> deleteStudent(String id) async {
    await (_db.delete(_db.studentsTable)..where((t) => t.id.equals(id))).go();
  }

  Future<Map<String, int>> getStatsByCollege() async {
    final rows = await _db.customSelect(
      'SELECT college, COUNT(*) as cnt FROM students GROUP BY college',
      readsFrom: {_db.studentsTable},
    ).get();
    return {for (final r in rows) r.read<String>('college'): r.read<int>('cnt')};
  }

  Future<Map<String, int>> getSummaryStats() async {
    final total = await _db.studentsTable.count().getSingle();
    final noCumulative = await (_db.select(_db.studentsTable)
          ..where((t) => t.hasCumulativeRecord.equals(false)))
        .get();
    final noPsych = await (_db.select(_db.studentsTable)
          ..where((t) => t.hasPsychTest.equals(false)))
        .get();
    return {
      'total': total,
      'noCumulative': noCumulative.length,
      'noPsych': noPsych.length,
    };
  }
}
