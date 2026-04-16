import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../data/datasources/counseling_local_datasource.dart';
import '../../domain/entities/counseling_session_entity.dart';

class CounselingFilterState {
  final String status;
  final String sessionType;
  final String dateFrom;
  final String dateTo;
  final int page;

  const CounselingFilterState({
    this.status = '',
    this.sessionType = '',
    this.dateFrom = '',
    this.dateTo = '',
    this.page = 0,
  });

  CounselingFilterState copyWith({
    String? status,
    String? sessionType,
    String? dateFrom,
    String? dateTo,
    int? page,
  }) =>
      CounselingFilterState(
        status: status ?? this.status,
        sessionType: sessionType ?? this.sessionType,
        dateFrom: dateFrom ?? this.dateFrom,
        dateTo: dateTo ?? this.dateTo,
        page: page ?? this.page,
      );

  CounselingFilter toFilter(int pageSize) => CounselingFilter(
        status: status.isEmpty ? null : status,
        sessionType: sessionType.isEmpty ? null : sessionType,
        dateFrom: dateFrom.isEmpty ? null : dateFrom,
        dateTo: dateTo.isEmpty ? null : dateTo,
        page: page,
        pageSize: pageSize,
      );
}

class CounselingFilterNotifier extends Notifier<CounselingFilterState> {
  @override
  CounselingFilterState build() => const CounselingFilterState();

  void setStatus(String v) => state = state.copyWith(status: v, page: 0);
  void setType(String v) => state = state.copyWith(sessionType: v, page: 0);
  void setDateFrom(String v) => state = state.copyWith(dateFrom: v, page: 0);
  void setDateTo(String v) => state = state.copyWith(dateTo: v, page: 0);
  void setPage(int p) => state = state.copyWith(page: p);
  void reset() => state = const CounselingFilterState();
}

final counselingFilterProvider =
    NotifierProvider<CounselingFilterNotifier, CounselingFilterState>(
        CounselingFilterNotifier.new);

const _pageSize = 15;

final counselingListProvider =
    FutureProvider<(List<CounselingSessionEntity>, int)>((ref) async {
  final filter = ref.watch(counselingFilterProvider);
  final ds = ref.watch(counselingDataSourceProvider);
  final (rows, total) = await ds.getSessions(filter.toFilter(_pageSize));
  return (rows.map(_mapToEntity).toList(), total);
});

final counselingByStudentProvider =
    FutureProvider.family<List<CounselingSessionEntity>, String>(
        (ref, studentId) async {
  final ds = ref.watch(counselingDataSourceProvider);
  final rows = await ds.getSessionsByStudentId(studentId);
  return rows.map(_mapToEntity).toList();
});

final upcomingFollowUpsProvider =
    FutureProvider<List<CounselingSessionEntity>>((ref) async {
  final ds = ref.watch(counselingDataSourceProvider);
  final rows = await ds.getUpcomingFollowUps();
  return rows.map(_mapToEntity).toList();
});

class CounselingFormState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const CounselingFormState(
      {this.isLoading = false, this.error, this.successMessage});
}

class CounselingFormNotifier extends Notifier<CounselingFormState> {
  @override
  CounselingFormState build() => const CounselingFormState();

  Future<bool> save(CounselingSessionsTableCompanion companion,
      {String? id}) async {
    state = const CounselingFormState(isLoading: true);
    try {
      final ds = ref.read(counselingDataSourceProvider);
      if (id == null) {
        await ds.createSession(companion);
      } else {
        await ds.updateSession(id, companion);
      }
      ref.invalidate(counselingListProvider);
      ref.invalidate(upcomingFollowUpsProvider);
      state = CounselingFormState(
          successMessage: id == null ? 'Session added' : 'Session updated');
      return true;
    } catch (e) {
      state = CounselingFormState(error: 'Error: $e');
      return false;
    }
  }

  Future<bool> delete(String id) async {
    state = const CounselingFormState(isLoading: true);
    try {
      await ref.read(counselingDataSourceProvider).deleteSession(id);
      ref.invalidate(counselingListProvider);
      state = const CounselingFormState(successMessage: 'Session deleted');
      return true;
    } catch (e) {
      state = CounselingFormState(error: 'Delete failed: $e');
      return false;
    }
  }
}

final counselingFormProvider =
    NotifierProvider<CounselingFormNotifier, CounselingFormState>(
        CounselingFormNotifier.new);

CounselingSessionEntity _mapToEntity(CounselingSessionsTableData d) =>
    CounselingSessionEntity(
      id: d.id,
      studentId: d.studentId,
      counselorId: d.counselorId,
      sessionType: d.sessionType,
      concern: d.concern,
      sessionDate: d.sessionDate,
      startTime: d.startTime,
      endTime: d.endTime,
      status: d.status,
      notes: d.notes,
      interventions: d.interventions,
      recommendations: d.recommendations,
      requiresFollowUp: d.requiresFollowUp,
      followUpDate: d.followUpDate,
      sessionNumber: d.sessionNumber,
      createdAt: d.createdAt,
      updatedAt: d.updatedAt,
    );
