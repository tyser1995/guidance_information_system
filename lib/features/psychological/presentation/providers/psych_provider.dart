import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../data/datasources/psych_local_datasource.dart';
import '../../domain/entities/psych_test_entity.dart';

class PsychFilterState {
  final String status;
  final String casScale;
  final String schoolYear;
  final bool? needsCounseling;
  final int page;

  const PsychFilterState({
    this.status = '',
    this.casScale = '',
    this.schoolYear = '',
    this.needsCounseling,
    this.page = 0,
  });

  PsychFilterState copyWith({
    String? status,
    String? casScale,
    String? schoolYear,
    bool? needsCounseling,
    int? page,
    bool clearCounseling = false,
  }) {
    return PsychFilterState(
      status: status ?? this.status,
      casScale: casScale ?? this.casScale,
      schoolYear: schoolYear ?? this.schoolYear,
      needsCounseling:
          clearCounseling ? null : (needsCounseling ?? this.needsCounseling),
      page: page ?? this.page,
    );
  }

  PsychFilter toFilter(int pageSize) => PsychFilter(
        status: status.isEmpty ? null : status,
        casScale: casScale.isEmpty ? null : casScale,
        schoolYear: schoolYear.isEmpty ? null : schoolYear,
        needsCounseling: needsCounseling,
        page: page,
        pageSize: pageSize,
      );
}

class PsychFilterNotifier extends Notifier<PsychFilterState> {
  @override
  PsychFilterState build() => const PsychFilterState();

  void setStatus(String v) => state = state.copyWith(status: v, page: 0);
  void setCasScale(String v) => state = state.copyWith(casScale: v, page: 0);
  void setSchoolYear(String v) =>
      state = state.copyWith(schoolYear: v, page: 0);
  void setNeedsCounseling(bool? v) =>
      state = state.copyWith(needsCounseling: v, clearCounseling: v == null, page: 0);
  void setPage(int p) => state = state.copyWith(page: p);
  void reset() => state = const PsychFilterState();
}

final psychFilterProvider =
    NotifierProvider<PsychFilterNotifier, PsychFilterState>(
        PsychFilterNotifier.new);

const _pageSize = 15;

final psychListProvider =
    FutureProvider<(List<PsychTestEntity>, int)>((ref) async {
  final filter = ref.watch(psychFilterProvider);
  final ds = ref.watch(psychDataSourceProvider);
  final (rows, total) = await ds.getTests(filter.toFilter(_pageSize));
  return (rows.map(_mapToEntity).toList(), total);
});

final psychByStudentProvider =
    FutureProvider.family<List<PsychTestEntity>, String>(
        (ref, studentId) async {
  final ds = ref.watch(psychDataSourceProvider);
  final rows = await ds.getTestsByStudentId(studentId);
  return rows.map(_mapToEntity).toList();
});

final casDistributionProvider = FutureProvider<Map<String, int>>((ref) async {
  return ref.watch(psychDataSourceProvider).getCasDistribution();
});

class PsychFormState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const PsychFormState(
      {this.isLoading = false, this.error, this.successMessage});
}

class PsychFormNotifier extends Notifier<PsychFormState> {
  @override
  PsychFormState build() => const PsychFormState();

  Future<bool> save(PsychologicalTestsTableCompanion companion,
      {String? id}) async {
    state = const PsychFormState(isLoading: true);
    try {
      final ds = ref.read(psychDataSourceProvider);
      if (id == null) {
        await ds.createTest(companion);
      } else {
        await ds.updateTest(id, companion);
      }
      ref.invalidate(psychListProvider);
      ref.invalidate(casDistributionProvider);
      state = PsychFormState(successMessage: id == null ? 'Test added' : 'Test updated');
      return true;
    } catch (e) {
      state = PsychFormState(error: 'Error: $e');
      return false;
    }
  }

  Future<bool> delete(String id) async {
    state = const PsychFormState(isLoading: true);
    try {
      await ref.read(psychDataSourceProvider).deleteTest(id);
      ref.invalidate(psychListProvider);
      state = const PsychFormState(successMessage: 'Test deleted');
      return true;
    } catch (e) {
      state = PsychFormState(error: 'Delete failed: $e');
      return false;
    }
  }
}

final psychFormProvider =
    NotifierProvider<PsychFormNotifier, PsychFormState>(PsychFormNotifier.new);

PsychTestEntity _mapToEntity(PsychologicalTestsTableData d) => PsychTestEntity(
      id: d.id,
      studentId: d.studentId,
      testType: d.testType,
      schoolYear: d.schoolYear,
      semester: d.semester,
      status: d.status,
      testDate: d.testDate,
      interpretedAt: d.interpretedAt,
      rawScores: d.rawScores,
      anxietyLevel: d.anxietyLevel,
      depressionLevel: d.depressionLevel,
      stressLevel: d.stressLevel,
      selfEsteemLevel: d.selfEsteemLevel,
      totalScore: d.totalScore,
      overallInterpretation: d.overallInterpretation,
      casScale: d.casScale,
      needsCounseling: d.needsCounseling,
      administeredBy: d.administeredBy,
      interpretedBy: d.interpretedBy,
      remarks: d.remarks,
      createdAt: d.createdAt,
      updatedAt: d.updatedAt,
    );
