import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'counseling_datasource.dart';

class CounselingFilter {
  final String? search;
  final String? status;
  final String? counselorId;
  final String? sessionType;
  final String? dateFrom;
  final String? dateTo;
  final int page;
  final int pageSize;

  const CounselingFilter({
    this.search,
    this.status,
    this.counselorId,
    this.sessionType,
    this.dateFrom,
    this.dateTo,
    this.page = 0,
    this.pageSize = 15,
  });
}

class CounselingLocalDataSource implements CounselingDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();

  CounselingLocalDataSource(this._db);

  Future<(List<CounselingSessionsTableData>, int)> getSessions(
      CounselingFilter filter) async {
    final q = _db.select(_db.counselingSessionsTable);
    q.where((t) {
      final conds = _buildConds(t, filter);
      return conds.isEmpty ? const Constant(true) : conds.reduce((a, b) => a & b);
    });

    final all = await q.get();
    final total = all.length;

    final paged = _db.select(_db.counselingSessionsTable);
    paged
      ..where((t) {
        final conds = _buildConds(t, filter);
        return conds.isEmpty ? const Constant(true) : conds.reduce((a, b) => a & b);
      })
      ..orderBy([(t) => OrderingTerm.desc(t.sessionDate)])
      ..limit(filter.pageSize, offset: filter.page * filter.pageSize);

    final rows = await paged.get();
    return (rows, total);
  }

  List<Expression<bool>> _buildConds(
      $CounselingSessionsTableTable t, CounselingFilter f) {
    final conds = <Expression<bool>>[];
    if (f.status != null && f.status!.isNotEmpty) {
      conds.add(t.status.equals(f.status!));
    }
    if (f.counselorId != null && f.counselorId!.isNotEmpty) {
      conds.add(t.counselorId.equals(f.counselorId!));
    }
    if (f.sessionType != null && f.sessionType!.isNotEmpty) {
      conds.add(t.sessionType.equals(f.sessionType!));
    }
    if (f.dateFrom != null && f.dateFrom!.isNotEmpty) {
      conds.add(t.sessionDate.isBiggerOrEqualValue(f.dateFrom!));
    }
    if (f.dateTo != null && f.dateTo!.isNotEmpty) {
      conds.add(t.sessionDate.isSmallerOrEqualValue(f.dateTo!));
    }
    return conds;
  }

  Future<CounselingSessionsTableData?> getSessionById(String id) async {
    return (_db.select(_db.counselingSessionsTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  Future<List<CounselingSessionsTableData>> getSessionsByStudentId(
      String studentId) async {
    return (_db.select(_db.counselingSessionsTable)
          ..where((t) => t.studentId.equals(studentId))
          ..orderBy([(t) => OrderingTerm.desc(t.sessionDate)]))
        .get();
  }

  Future<CounselingSessionsTableData> createSession(
      CounselingSessionsTableCompanion data) async {
    final id = _uuid.v4();
    final companion = data.copyWith(
      id: Value(id),
      createdAt: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    );
    await _db.into(_db.counselingSessionsTable).insert(companion);
    return (await getSessionById(id))!;
  }

  Future<void> updateSession(
      String id, CounselingSessionsTableCompanion data) async {
    await (_db.update(_db.counselingSessionsTable)
          ..where((t) => t.id.equals(id)))
        .write(data.copyWith(updatedAt: Value(DateTime.now())));
  }

  Future<void> deleteSession(String id) async {
    await (_db.delete(_db.counselingSessionsTable)
          ..where((t) => t.id.equals(id)))
        .go();
  }

  Future<List<CounselingSessionsTableData>> getUpcomingFollowUps() async {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    return (_db.select(_db.counselingSessionsTable)
          ..where((t) =>
              t.requiresFollowUp.equals(true) &
              t.followUpDate.isBiggerOrEqualValue(today) &
              t.status.equals('scheduled'))
          ..orderBy([(t) => OrderingTerm.asc(t.followUpDate)]))
        .get();
  }
}
