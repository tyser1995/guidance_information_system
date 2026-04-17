import 'package:drift/drift.dart' show Value;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'counseling_datasource.dart';
import 'counseling_local_datasource.dart' show CounselingFilter;

class CounselingRemoteDataSource implements CounselingDataSource {
  final SupabaseClient _client;
  final _uuid = const Uuid();

  CounselingRemoteDataSource(this._client);

  static const _table = 'counseling_sessions';

  // ─── Mapper ─────────────────────────────────────────────────────────────────

  CounselingSessionsTableData _fromRow(Map<String, dynamic> r) =>
      CounselingSessionsTableData(
        id: r['id'] as String,
        studentId: r['student_id'] as String,
        counselorId: r['counselor_id'] as String,
        sessionType: r['session_type'] as String,
        concern: r['concern'] as String,
        sessionDate: r['session_date'] as String,
        startTime: r['start_time'] as String?,
        endTime: r['end_time'] as String?,
        status: r['status'] as String? ?? 'scheduled',
        notes: r['notes'] as String?,
        interventions: r['interventions'] as String?,
        recommendations: r['recommendations'] as String?,
        requiresFollowUp: r['requires_follow_up'] as bool? ?? false,
        followUpDate: r['follow_up_date'] as String?,
        sessionNumber: r['session_number'] as int? ?? 1,
        createdAt: r['created_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['created_at'] as String),
        updatedAt: r['updated_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['updated_at'] as String),
      );

  // ─── Queries ─────────────────────────────────────────────────────────────────

  @override
  Future<(List<CounselingSessionsTableData>, int)> getSessions(
      CounselingFilter filter) async {
    var query = _client.from(_table).select();

    if (filter.status != null && filter.status!.isNotEmpty) {
      query = query.eq('status', filter.status!);
    }
    if (filter.counselorId != null && filter.counselorId!.isNotEmpty) {
      query = query.eq('counselor_id', filter.counselorId!);
    }
    if (filter.sessionType != null && filter.sessionType!.isNotEmpty) {
      query = query.eq('session_type', filter.sessionType!);
    }
    if (filter.dateFrom != null && filter.dateFrom!.isNotEmpty) {
      query = query.gte('session_date', filter.dateFrom!);
    }
    if (filter.dateTo != null && filter.dateTo!.isNotEmpty) {
      query = query.lte('session_date', filter.dateTo!);
    }

    final res = await query
        .order('session_date', ascending: false)
        .range(
          filter.page * filter.pageSize,
          (filter.page + 1) * filter.pageSize - 1,
        )
        .count(CountOption.exact);

    final total = res.count;
    final rows = (res.data as List)
        .map<CounselingSessionsTableData>((r) => _fromRow(r as Map<String, dynamic>))
        .toList();
    return (rows, total);
  }

  @override
  Future<CounselingSessionsTableData?> getSessionById(String id) async {
    final res =
        await _client.from(_table).select().eq('id', id).maybeSingle();
    return res == null ? null : _fromRow(res);
  }

  @override
  Future<List<CounselingSessionsTableData>> getSessionsByStudentId(
      String studentId) async {
    final res = await _client
        .from(_table)
        .select()
        .eq('student_id', studentId)
        .order('session_date', ascending: false);
    return res.map<CounselingSessionsTableData>(_fromRow).toList();
  }

  @override
  Future<CounselingSessionsTableData> createSession(
      CounselingSessionsTableCompanion data) async {
    final id = _uuid.v4();
    final now = DateTime.now().toIso8601String();
    await _client.from(_table).insert({
      'id': id,
      'student_id': data.studentId.value,
      'counselor_id': data.counselorId.value,
      'session_type': data.sessionType.value,
      'concern': data.concern.value,
      'session_date': data.sessionDate.value,
      'start_time': data.startTime.present ? data.startTime.value : null,
      'end_time': data.endTime.present ? data.endTime.value : null,
      'status': data.status.present ? data.status.value : 'scheduled',
      'notes': data.notes.present ? data.notes.value : null,
      'interventions': data.interventions.present ? data.interventions.value : null,
      'recommendations': data.recommendations.present ? data.recommendations.value : null,
      'requires_follow_up': data.requiresFollowUp.present ? data.requiresFollowUp.value : false,
      'follow_up_date': data.followUpDate.present ? data.followUpDate.value : null,
      'session_number': data.sessionNumber.present ? data.sessionNumber.value : 1,
      'created_at': now,
      'updated_at': now,
    });
    return (await getSessionById(id))!;
  }

  @override
  Future<void> updateSession(
      String id, CounselingSessionsTableCompanion data) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };
    void set(String key, Value val) {
      if (val.present) updates[key] = val.value;
    }

    set('student_id', data.studentId);
    set('counselor_id', data.counselorId);
    set('session_type', data.sessionType);
    set('concern', data.concern);
    set('session_date', data.sessionDate);
    set('start_time', data.startTime);
    set('end_time', data.endTime);
    set('status', data.status);
    set('notes', data.notes);
    set('interventions', data.interventions);
    set('recommendations', data.recommendations);
    set('requires_follow_up', data.requiresFollowUp);
    set('follow_up_date', data.followUpDate);
    set('session_number', data.sessionNumber);

    await _client.from(_table).update(updates).eq('id', id);
  }

  @override
  Future<void> deleteSession(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  @override
  Future<List<CounselingSessionsTableData>> getUpcomingFollowUps() async {
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final res = await _client
        .from(_table)
        .select()
        .eq('requires_follow_up', true)
        .gte('follow_up_date', today)
        .eq('status', 'scheduled')
        .order('follow_up_date', ascending: true);
    return res.map<CounselingSessionsTableData>(_fromRow).toList();
  }
}
