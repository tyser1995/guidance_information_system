import '../../../../database/app_database.dart';
import 'counseling_local_datasource.dart';

export 'counseling_local_datasource.dart' show CounselingFilter;

abstract class CounselingDataSource {
  Future<(List<CounselingSessionsTableData>, int)> getSessions(CounselingFilter filter);
  Future<CounselingSessionsTableData?> getSessionById(String id);
  Future<List<CounselingSessionsTableData>> getSessionsByStudentId(String studentId);
  Future<CounselingSessionsTableData> createSession(CounselingSessionsTableCompanion data);
  Future<void> updateSession(String id, CounselingSessionsTableCompanion data);
  Future<void> deleteSession(String id);
  Future<List<CounselingSessionsTableData>> getUpcomingFollowUps();
}
