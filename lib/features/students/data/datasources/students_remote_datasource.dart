import 'package:drift/drift.dart' show Value;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../database/app_database.dart';
import 'student_datasource.dart';
import 'students_local_datasource.dart' show StudentsFilter;

class StudentsRemoteDataSource implements StudentDataSource {
  final SupabaseClient _client;
  final _uuid = const Uuid();

  StudentsRemoteDataSource(this._client);

  static const _table = 'students';

  // ─── Mapper ─────────────────────────────────────────────────────────────────

  StudentsTableData _fromRow(Map<String, dynamic> r) => StudentsTableData(
        id: r['id'] as String,
        studentId: r['student_id'] as String,
        firstName: r['first_name'] as String,
        middleName: r['middle_name'] as String?,
        lastName: r['last_name'] as String,
        suffix: r['suffix'] as String?,
        gender: r['gender'] as String,
        birthDate: r['birth_date'] == null
            ? null
            : DateTime.parse(r['birth_date'] as String),
        birthPlace: r['birth_place'] as String?,
        address: r['address'] as String?,
        phone: r['phone'] as String?,
        email: r['email'] as String?,
        religion: r['religion'] as String?,
        nationality: r['nationality'] as String? ?? 'Filipino',
        college: r['college'] as String,
        course: r['course'] as String,
        yearLevel: r['year_level'] as String,
        studentType: r['student_type'] as String,
        status: r['status'] as String? ?? 'active',
        fatherName: r['father_name'] as String?,
        fatherOccupation: r['father_occupation'] as String?,
        motherName: r['mother_name'] as String?,
        motherOccupation: r['mother_occupation'] as String?,
        parentAddress: r['parent_address'] as String?,
        parentPhone: r['parent_phone'] as String?,
        emergencyContact: r['emergency_contact'] as String?,
        emergencyRelation: r['emergency_relation'] as String?,
        emergencyPhone: r['emergency_phone'] as String?,
        hasCumulativeRecord: r['has_cumulative_record'] as bool? ?? false,
        hasPsychTest: r['has_psych_test'] as bool? ?? false,
        counselorId: r['counselor_id'] as String?,
        remarks: r['remarks'] as String?,
        enrolledAt: r['enrolled_at'] == null
            ? null
            : DateTime.parse(r['enrolled_at'] as String),
        createdAt: r['created_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['created_at'] as String),
        updatedAt: r['updated_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['updated_at'] as String),
      );

  // ─── Queries ─────────────────────────────────────────────────────────────────

  @override
  Future<(List<StudentsTableData>, int)> getStudents(
      StudentsFilter filter) async {
    var query = _client.from(_table).select();

    if (filter.search != null && filter.search!.isNotEmpty) {
      final s = '%${filter.search!}%';
      query = query.or(
          'first_name.ilike.$s,last_name.ilike.$s,student_id.ilike.$s,course.ilike.$s');
    }
    if (filter.college != null && filter.college!.isNotEmpty) {
      query = query.eq('college', filter.college!);
    }
    if (filter.studentType != null && filter.studentType!.isNotEmpty) {
      query = query.eq('student_type', filter.studentType!);
    }
    if (filter.status != null && filter.status!.isNotEmpty) {
      query = query.eq('status', filter.status!);
    }
    if (filter.hasCumulativeRecord != null) {
      query = query.eq('has_cumulative_record', filter.hasCumulativeRecord!);
    }
    if (filter.hasPsychTest != null) {
      query = query.eq('has_psych_test', filter.hasPsychTest!);
    }

    final res = await query
        .order('last_name', ascending: true)
        .order('first_name', ascending: true)
        .range(
          filter.page * filter.pageSize,
          (filter.page + 1) * filter.pageSize - 1,
        )
        .count(CountOption.exact);

    final total = res.count;
    final rows =
        (res.data as List).map<StudentsTableData>((r) => _fromRow(r as Map<String, dynamic>)).toList();
    return (rows, total);
  }

  @override
  Future<StudentsTableData?> getStudentById(String id) async {
    final res =
        await _client.from(_table).select().eq('id', id).maybeSingle();
    return res == null ? null : _fromRow(res);
  }

  @override
  Future<StudentsTableData?> getStudentByStudentId(String studentId) async {
    final res = await _client
        .from(_table)
        .select()
        .eq('student_id', studentId)
        .maybeSingle();
    return res == null ? null : _fromRow(res);
  }

  @override
  Future<StudentsTableData> createStudent(StudentsTableCompanion data) async {
    final id = _uuid.v4();
    final now = DateTime.now().toIso8601String();
    await _client.from(_table).insert({
      'id': id,
      'student_id': data.studentId.value,
      'first_name': data.firstName.value,
      'middle_name': data.middleName.present ? data.middleName.value : null,
      'last_name': data.lastName.value,
      'suffix': data.suffix.present ? data.suffix.value : null,
      'gender': data.gender.value,
      'birth_date':
          data.birthDate.present ? data.birthDate.value?.toIso8601String() : null,
      'birth_place': data.birthPlace.present ? data.birthPlace.value : null,
      'address': data.address.present ? data.address.value : null,
      'phone': data.phone.present ? data.phone.value : null,
      'email': data.email.present ? data.email.value : null,
      'religion': data.religion.present ? data.religion.value : null,
      'nationality': data.nationality.present ? data.nationality.value : 'Filipino',
      'college': data.college.value,
      'course': data.course.value,
      'year_level': data.yearLevel.value,
      'student_type': data.studentType.value,
      'status': data.status.present ? data.status.value : 'active',
      'father_name': data.fatherName.present ? data.fatherName.value : null,
      'father_occupation': data.fatherOccupation.present ? data.fatherOccupation.value : null,
      'mother_name': data.motherName.present ? data.motherName.value : null,
      'mother_occupation': data.motherOccupation.present ? data.motherOccupation.value : null,
      'parent_address': data.parentAddress.present ? data.parentAddress.value : null,
      'parent_phone': data.parentPhone.present ? data.parentPhone.value : null,
      'emergency_contact': data.emergencyContact.present ? data.emergencyContact.value : null,
      'emergency_relation': data.emergencyRelation.present ? data.emergencyRelation.value : null,
      'emergency_phone': data.emergencyPhone.present ? data.emergencyPhone.value : null,
      'has_cumulative_record': data.hasCumulativeRecord.present ? data.hasCumulativeRecord.value : false,
      'has_psych_test': data.hasPsychTest.present ? data.hasPsychTest.value : false,
      'counselor_id': data.counselorId.present ? data.counselorId.value : null,
      'remarks': data.remarks.present ? data.remarks.value : null,
      'enrolled_at': data.enrolledAt.present ? data.enrolledAt.value?.toIso8601String() : null,
      'created_at': now,
      'updated_at': now,
    });
    return (await getStudentById(id))!;
  }

  @override
  Future<void> updateStudent(String id, StudentsTableCompanion data) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };
    void set(String key, Value val) {
      if (val.present) updates[key] = val.value;
    }

    set('student_id', data.studentId);
    set('first_name', data.firstName);
    set('middle_name', data.middleName);
    set('last_name', data.lastName);
    set('suffix', data.suffix);
    set('gender', data.gender);
    if (data.birthDate.present) {
      updates['birth_date'] = data.birthDate.value?.toIso8601String();
    }
    set('birth_place', data.birthPlace);
    set('address', data.address);
    set('phone', data.phone);
    set('email', data.email);
    set('religion', data.religion);
    set('nationality', data.nationality);
    set('college', data.college);
    set('course', data.course);
    set('year_level', data.yearLevel);
    set('student_type', data.studentType);
    set('status', data.status);
    set('father_name', data.fatherName);
    set('father_occupation', data.fatherOccupation);
    set('mother_name', data.motherName);
    set('mother_occupation', data.motherOccupation);
    set('parent_address', data.parentAddress);
    set('parent_phone', data.parentPhone);
    set('emergency_contact', data.emergencyContact);
    set('emergency_relation', data.emergencyRelation);
    set('emergency_phone', data.emergencyPhone);
    set('has_cumulative_record', data.hasCumulativeRecord);
    set('has_psych_test', data.hasPsychTest);
    set('counselor_id', data.counselorId);
    set('remarks', data.remarks);
    if (data.enrolledAt.present) {
      updates['enrolled_at'] = data.enrolledAt.value?.toIso8601String();
    }

    await _client.from(_table).update(updates).eq('id', id);
  }

  @override
  Future<void> deleteStudent(String id) async {
    await _client.from(_table).delete().eq('id', id);
  }

  @override
  Future<Map<String, int>> getStatsByCollege() async {
    final res = await _client.rpc('gis_stats_by_college');
    if (res is List) {
      return {
        for (final r in res as List<dynamic>)
          (r as Map<String, dynamic>)['college'] as String:
              (r['cnt'] as num).toInt()
      };
    }
    return {};
  }

  @override
  Future<Map<String, int>> getSummaryStats() async {
    final total = await _client
        .from(_table)
        .select()
        .count(CountOption.exact);
    final noCum = await _client
        .from(_table)
        .select()
        .eq('has_cumulative_record', false)
        .count(CountOption.exact);
    final noPsych = await _client
        .from(_table)
        .select()
        .eq('has_psych_test', false)
        .count(CountOption.exact);
    return {
      'total': total.count,
      'noCumulative': noCum.count,
      'noPsych': noPsych.count,
    };
  }
}
