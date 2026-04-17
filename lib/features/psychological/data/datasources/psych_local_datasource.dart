import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'psych_datasource.dart';

class PsychFilter {
  final String? search;
  final String? status;
  final String? casScale;
  final String? schoolYear;
  final bool? needsCounseling;
  final int page;
  final int pageSize;

  const PsychFilter({
    this.search,
    this.status,
    this.casScale,
    this.schoolYear,
    this.needsCounseling,
    this.page = 0,
    this.pageSize = 15,
  });
}

class PsychLocalDataSource implements PsychDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();

  PsychLocalDataSource(this._db);

  Future<(List<PsychologicalTestsTableData>, int)> getTests(PsychFilter filter) async {
    final countQ = _db.selectOnly(_db.psychologicalTestsTable)
      ..addColumns([_db.psychologicalTestsTable.id.count()]);
    _applyConditionsJoin(countQ, filter);
    final total = await countQ
        .map((r) => r.read(_db.psychologicalTestsTable.id.count()) ?? 0)
        .getSingle();

    final q = _db.select(_db.psychologicalTestsTable);
    q.where((t) {
      final conds = _buildConds(t, filter);
      return conds.isEmpty ? const Constant(true) : conds.reduce((a, b) => a & b);
    });
    q
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)])
      ..limit(filter.pageSize, offset: filter.page * filter.pageSize);
    final rows = await q.get();
    return (rows, total);
  }

  void _applyConditionsJoin(JoinedSelectStatement q, PsychFilter f) {
    final t = _db.psychologicalTestsTable;
    final conds = <Expression<bool>>[];
    if (f.status != null && f.status!.isNotEmpty) {
      conds.add(t.status.equals(f.status!));
    }
    if (f.casScale != null && f.casScale!.isNotEmpty) {
      conds.add(t.casScale.equals(f.casScale!));
    }
    if (f.schoolYear != null && f.schoolYear!.isNotEmpty) {
      conds.add(t.schoolYear.equals(f.schoolYear!));
    }
    if (f.needsCounseling != null) {
      conds.add(t.needsCounseling.equals(f.needsCounseling!));
    }
    if (conds.isNotEmpty) q.where(conds.reduce((a, b) => a & b));
  }

  List<Expression<bool>> _buildConds($PsychologicalTestsTableTable t, PsychFilter f) {
    final conds = <Expression<bool>>[];
    if (f.status != null && f.status!.isNotEmpty) {
      conds.add(t.status.equals(f.status!));
    }
    if (f.casScale != null && f.casScale!.isNotEmpty) {
      conds.add(t.casScale.equals(f.casScale!));
    }
    if (f.schoolYear != null && f.schoolYear!.isNotEmpty) {
      conds.add(t.schoolYear.equals(f.schoolYear!));
    }
    if (f.needsCounseling != null) {
      conds.add(t.needsCounseling.equals(f.needsCounseling!));
    }
    return conds;
  }

  Future<PsychologicalTestsTableData?> getTestById(String id) async {
    return (_db.select(_db.psychologicalTestsTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<PsychologicalTestsTableData>> getTestsByStudentId(
      String studentId) async {
    return (_db.select(_db.psychologicalTestsTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
        .get();
  }

  Future<PsychologicalTestsTableData> createTest(
      PsychologicalTestsTableCompanion data) async {
    final id = _uuid.v4();
    final companion = data.copyWith(
      id: Value(id),
      createdAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    );
    await _db.into(_db.psychologicalTestsTable).insert(companion);
    // Update student psych test flag
    await (_db.update(_db.studentsTable)
          ..where((t) => t.id.equals(data.studentId.value)))
        .write(StudentsTableCompanion(
      hasPsychTest: const Value(true),
      updatedAt: Value(DateTime.now()),
    ));
    return (await getTestById(id))!;
  }

  Future<void> updateTest(
      String id, PsychologicalTestsTableCompanion data) async {
    await (_db.update(_db.psychologicalTestsTable)
          ..where((t) => t.id.equals(id)))
        .write(data.copyWith(updatedAt: Value(DateTime.now())));
  }

  Future<void> deleteTest(String id) async {
    await (_db.delete(_db.psychologicalTestsTable)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  Future<Map<String, int>> getCasDistribution() async {
    final rows = await _db.customSelect(
      'SELECT cas_scale, COUNT(*) as cnt FROM psychological_tests WHERE cas_scale IS NOT NULL GROUP BY cas_scale',
      readsFrom: {_db.psychologicalTestsTable},
    ).get();
    return {for (final r in rows) r.read<String>('cas_scale'): r.read<int>('cnt')};
  }
}
