import '../../../../database/app_database.dart';
import 'students_local_datasource.dart';

export 'students_local_datasource.dart' show StudentsFilter;

abstract class StudentDataSource {
  Future<(List<StudentsTableData>, int)> getStudents(StudentsFilter filter);
  Future<StudentsTableData?> getStudentById(String id);
  Future<StudentsTableData?> getStudentByStudentId(String studentId);
  Future<StudentsTableData> createStudent(StudentsTableCompanion data);
  Future<void> updateStudent(String id, StudentsTableCompanion data);
  Future<void> deleteStudent(String id);
  Future<Map<String, int>> getStatsByCollege();
  Future<Map<String, int>> getSummaryStats();
}
