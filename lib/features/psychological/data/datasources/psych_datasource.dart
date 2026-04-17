import '../../../../database/app_database.dart';
import 'psych_local_datasource.dart';

export 'psych_local_datasource.dart' show PsychFilter;

abstract class PsychDataSource {
  Future<(List<PsychologicalTestsTableData>, int)> getTests(PsychFilter filter);
  Future<PsychologicalTestsTableData?> getTestById(String id);
  Future<List<PsychologicalTestsTableData>> getTestsByStudentId(String studentId);
  Future<PsychologicalTestsTableData> createTest(PsychologicalTestsTableCompanion data);
  Future<void> updateTest(String id, PsychologicalTestsTableCompanion data);
  Future<void> deleteTest(String id);
  Future<Map<String, int>> getCasDistribution();
}
