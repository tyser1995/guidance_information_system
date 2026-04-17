import 'package:drift/drift.dart' show Value;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'psych_datasource.dart';
import 'psych_local_datasource.dart' show PsychFilter;

class PsychRemoteDataSource implements PsychDataSource {
  final SupabaseClient _client;
  final _uuid = const Uuid();

  PsychRemoteDataSource(this._client);

  static const _table = 'psychological_tests';
  static const _studentsTable = 'students';

  // ─── Mapper ─────────────────────────────────────────────────────────────────

  PsychologicalTestsTableData _fromRow(Map<String, dynamic> r) =>
      PsychologicalTestsTableData(
        id: r['id'] as String,
        studentId: r['student_id'] as String,
        testType: r['test_type'] as String,
        schoolYear: r['school_year'] as String,
        semester: r['semester'] as String,
        status: r['status'] as String? ?? 'pending',
        testDate: r['test_date'] == null
            ? null
            : DateTime.parse(r['test_date'] as String),
        interpretedAt: r['interpreted_at'] == null
            ? null
            : DateTime.parse(r['interpreted_at'] as String),
        rawScores: r['raw_scores'] as String?,
        anxietyLevel: r['anxiety_level'] as String?,
        depressionLevel: r['depression_level'] as String?,
        stressLevel: r['stress_level'] as String?,
        selfEsteemLevel: r['self_esteem_level'] as String?,
        totalScore: r['total_score'] == null
            ? null
            : (r['total_score'] as num).toDouble(),
        overallInterpretation: r['overall_interpretation'] as String?,
        casScale: r['cas_scale'] as String?,
        needsCounseling: r['needs_counseling'] as bool? ?? false,
        administeredBy: r['administered_by'] as String?,
        interpretedBy: r['interpreted_by'] as String?,
        remarks: r['remarks'] as String?,
        createdAt: r['created_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['created_at'] as String),
        updatedAt: r['updated_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['updated_at'] as String),
      );

  // ─── Queries ─────────────────────────────────────────────────────────────────

  @override
  Future<(List<PsychologicalTestsTableData>, int)> getTests(
      PsychFilter filter) async {
    var query = _client.from(_table).select();

    if (filter.status != null && filter.status!.isNotEmpty) {
      query = query.eq('status', filter.status!);
    }
    if (filter.casScale != null && filter.casScale!.isNotEmpty) {
      query = query.eq('cas_scale', filter.casScale!);
    }
    if (filter.schoolYear != null && filter.schoolYear!.isNotEmpty) {
      query = query.eq('school_year', filter.schoolYear!);
    }
    if (filter.needsCounseling != null) {
      query = query.eq('needs_counseling', filter.needsCounseling!);
    }

    final res = await query
        .order('created_at', ascending: false)
        .range(
          filter.page * filter.pageSize,
          (filter.page + 1) * filter.pageSize - 1,
        )
        .count(CountOption.exact);

    final total = res.count;
    final rows = (res.data as List)
        .map<PsychologicalTestsTableData>((r) => _fromRow(r as Map<String, dynamic>))
        .toList();
    return (rows, total);
  }

  @override
  Future<PsychologicalTestsTableData?> getTestById(String id) async {
    final res =
        await _client.from(_table).select().eq('id', id).maybeSingle();
    return res == null ? null : _fromRow(res);
  }

  @override
  Future<List<PsychologicalTestsTableData>> getTestsByStudentId(
      String studentId) async {
    final res = await _client
        .from(_table)
        .select()
        .eq('student_id', studentId)
        .order('created_at', ascending: false);
    return res.map<PsychologicalTestsTableData>(_fromRow).toList();
  }

  @override
  Future<PsychologicalTestsTableData> createTest(
      PsychologicalTestsTableCompanion data) async {
    final id = _uuid.v4();
    final now = DateTime.now().toIso8601String();
    await _client.from(_table).insert({
      'id': id,
      'student_id': data.studentId.value,
      'test_type': data.testType.value,
      'school_year': data.schoolYear.value,
      'semester': data.semester.value,
      'status': data.status.present ? data.status.value : 'pending',
      'test_date': data.testDate.present ? data.testDate.value?.toIso8601String() : null,
      'raw_scores': data.rawScores.present ? data.rawScores.value : null,
      'anxiety_level': data.anxietyLevel.present ? data.anxietyLevel.value : null,
      'depression_level': data.depressionLevel.present ? data.depressionLevel.value : null,
      'stress_level': data.stressLevel.present ? data.stressLevel.value : null,
      'self_esteem_level': data.selfEsteemLevel.present ? data.selfEsteemLevel.value : null,
      'total_score': data.totalScore.present ? data.totalScore.value : null,
      'overall_interpretation': data.overallInterpretation.present ? data.overallInterpretation.value : null,
      'cas_scale': data.casScale.present ? data.casScale.value : null,
      'needs_counseling': data.needsCounseling.present ? data.needsCounseling.value : false,
      'administered_by': data.administeredBy.present ? data.administeredBy.value : null,
      'interpreted_by': data.interpretedBy.present ? data.interpretedBy.value : null,
      'remarks': data.remarks.present ? data.remarks.value : null,
      'created_at': now,
      'updated_at': now,
    });

    // Update student psych test flag
    await _client.from(_studentsTable).update({
      'has_psych_test': true,
      'updated_at': now,
    }).eq('id', data.studentId.value);

    return (await getTestById(id))!;
  }

  @override
  Future<void> updateTest(
      String id, PsychologicalTestsTableCompanion data) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };
    void set(String key, Value val) {
      if (val.present) updates[key] = val.value;
    }

    set('test_type', data.testType);
    set('school_year', data.schoolYear);
    set('semester', data.semester);
    set('status', data.status);
    if (data.testDate.present) {
      updates['test_date'] = data.testDate.value?.toIso8601String();
    }
    set('raw_scores', data.rawScores);
    set('anxiety_level', data.anxietyLevel);
    set('depression_level', data.depressionLevel);
    set('stress_level', data.stressLevel);
    set('self_esteem_level', data.selfEsteemLevel);
    set('total_score', data.totalScore);
    set('overall_interpretation', data.overallInterpretation);
    set('cas_scale', data.casScale);
    set('needs_counseling', data.needsCounseling);
    set('administered_by', data.administeredBy);
    set('interpreted_by', data.interpretedBy);
    set('remarks', data.remarks);

    await _client.from(_table).update(updates).eq('id', id);
  }

  @override
  Future<void> deleteTest(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  @override
  Future<Map<String, int>> getCasDistribution() async {
    final res = await _client
        .from(_table)
        .select('cas_scale')
        .not('cas_scale', 'is', null);
    final map = <String, int>{};
    for (final r in res) {
      final key = r['cas_scale'] as String;
      map[key] = (map[key] ?? 0) + 1;
    }
    return map;
  }
}
