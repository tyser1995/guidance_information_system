import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../data/datasources/students_local_datasource.dart';
import '../../domain/entities/student_entity.dart';

// ─── Filter state ─────────────────────────────────────────────────────────────

class StudentFilterState {
  final String search;
  final String college;
  final String studentType;
  final String status;
  final bool? hasCumulativeRecord;
  final bool? hasPsychTest;
  final int page;

  const StudentFilterState({
    this.search = '',
    this.college = '',
    this.studentType = '',
    this.status = '',
    this.hasCumulativeRecord,
    this.hasPsychTest,
    this.page = 0,
  });

  StudentFilterState copyWith({
    String? search,
    String? college,
    String? studentType,
    String? status,
    bool? hasCumulativeRecord,
    bool? hasPsychTest,
    int? page,
    bool clearCumulative = false,
    bool clearPsych = false,
  }) {
    return StudentFilterState(
      search: search ?? this.search,
      college: college ?? this.college,
      studentType: studentType ?? this.studentType,
      status: status ?? this.status,
      hasCumulativeRecord: clearCumulative
          ? null
          : (hasCumulativeRecord ?? this.hasCumulativeRecord),
      hasPsychTest: clearPsych ? null : (hasPsychTest ?? this.hasPsychTest),
      page: page ?? this.page,
    );
  }

  StudentsFilter toFilter(int pageSize) => StudentsFilter(
        search: search.isEmpty ? null : search,
        college: college.isEmpty ? null : college,
        studentType: studentType.isEmpty ? null : studentType,
        status: status.isEmpty ? null : status,
        hasCumulativeRecord: hasCumulativeRecord,
        hasPsychTest: hasPsychTest,
        page: page,
        pageSize: pageSize,
      );
}

class StudentsFilterNotifier extends Notifier<StudentFilterState> {
  @override
  StudentFilterState build() => const StudentFilterState();

  void setSearch(String v) => state = state.copyWith(search: v, page: 0);
  void setCollege(String v) => state = state.copyWith(college: v, page: 0);
  void setType(String v) => state = state.copyWith(studentType: v, page: 0);
  void setStatus(String v) => state = state.copyWith(status: v, page: 0);
  void setCumulative(bool? v) =>
      state = state.copyWith(hasCumulativeRecord: v, clearCumulative: v == null, page: 0);
  void setPsych(bool? v) =>
      state = state.copyWith(hasPsychTest: v, clearPsych: v == null, page: 0);
  void setPage(int p) => state = state.copyWith(page: p);
  void reset() => state = const StudentFilterState();
}

final studentsFilterProvider =
    NotifierProvider<StudentsFilterNotifier, StudentFilterState>(
        StudentsFilterNotifier.new);

// ─── Students list ────────────────────────────────────────────────────────────

const _pageSize = 15;

final studentsListProvider =
    FutureProvider<(List<StudentEntity>, int)>((ref) async {
  final filter = ref.watch(studentsFilterProvider);
  final ds = ref.watch(studentsDataSourceProvider);
  final (rows, total) = await ds.getStudents(filter.toFilter(_pageSize));
  return (rows.map(_mapToEntity).toList(), total);
});

// ─── Single student ───────────────────────────────────────────────────────────

final studentDetailProvider =
    FutureProvider.family<StudentEntity?, String>((ref, id) async {
  final ds = ref.watch(studentsDataSourceProvider);
  final row = await ds.getStudentById(id);
  if (row == null) return null;
  return _mapToEntity(row);
});

// ─── Stats ────────────────────────────────────────────────────────────────────

final studentStatsProvider = FutureProvider<Map<String, int>>((ref) async {
  final ds = ref.watch(studentsDataSourceProvider);
  return ds.getSummaryStats();
});

// ─── Mutation ─────────────────────────────────────────────────────────────────

class StudentFormState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const StudentFormState({
    this.isLoading = false,
    this.error,
    this.successMessage,
  });
}

class StudentFormNotifier extends Notifier<StudentFormState> {
  @override
  StudentFormState build() => const StudentFormState();

  Future<bool> save(StudentsTableCompanion companion, {String? id}) async {
    state = const StudentFormState(isLoading: true);
    try {
      final ds = ref.read(studentsDataSourceProvider);
      if (id == null) {
        await ds.createStudent(companion);
      } else {
        await ds.updateStudent(id, companion);
      }
      ref.invalidate(studentsListProvider);
      ref.invalidate(studentStatsProvider);
      state = StudentFormState(
          successMessage: id == null ? 'Student added' : 'Student updated');
      return true;
    } catch (e) {
      state = StudentFormState(error: 'Error: $e');
      return false;
    }
  }

  Future<bool> delete(String id) async {
    state = const StudentFormState(isLoading: true);
    try {
      final ds = ref.read(studentsDataSourceProvider);
      await ds.deleteStudent(id);
      ref.invalidate(studentsListProvider);
      ref.invalidate(studentStatsProvider);
      state = const StudentFormState(successMessage: 'Student deleted');
      return true;
    } catch (e) {
      state = StudentFormState(error: 'Delete failed: $e');
      return false;
    }
  }
}

final studentFormProvider =
    NotifierProvider<StudentFormNotifier, StudentFormState>(
        StudentFormNotifier.new);

// ─── Mapper ───────────────────────────────────────────────────────────────────

StudentEntity _mapToEntity(StudentsTableData d) => StudentEntity(
      id: d.id,
      studentId: d.studentId,
      firstName: d.firstName,
      middleName: d.middleName,
      lastName: d.lastName,
      suffix: d.suffix,
      gender: d.gender,
      birthDate: d.birthDate,
      birthPlace: d.birthPlace,
      address: d.address,
      phone: d.phone,
      email: d.email,
      religion: d.religion,
      nationality: d.nationality,
      college: d.college,
      course: d.course,
      yearLevel: d.yearLevel,
      studentType: d.studentType,
      status: d.status,
      fatherName: d.fatherName,
      fatherOccupation: d.fatherOccupation,
      motherName: d.motherName,
      motherOccupation: d.motherOccupation,
      parentAddress: d.parentAddress,
      parentPhone: d.parentPhone,
      emergencyContact: d.emergencyContact,
      emergencyRelation: d.emergencyRelation,
      emergencyPhone: d.emergencyPhone,
      hasCumulativeRecord: d.hasCumulativeRecord,
      hasPsychTest: d.hasPsychTest,
      counselorId: d.counselorId,
      remarks: d.remarks,
      profileImageUrl: d.profileImageUrl,
      enrolledAt: d.enrolledAt,
      createdAt: d.createdAt,
      updatedAt: d.updatedAt,
    );
