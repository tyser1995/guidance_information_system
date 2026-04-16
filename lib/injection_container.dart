import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'database/app_database.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/students/data/datasources/students_local_datasource.dart';
import 'features/psychological/data/datasources/psych_local_datasource.dart';
import 'features/counseling/data/datasources/counseling_local_datasource.dart';
import 'features/backup/data/datasources/backup_datasource.dart';

// ─── Database ─────────────────────────────────────────────────────────────────

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// ─── Data sources ─────────────────────────────────────────────────────────────

final authDataSourceProvider = Provider<AuthLocalDataSource>((ref) {
  return AuthLocalDataSource(ref.watch(databaseProvider));
});

final studentsDataSourceProvider = Provider<StudentsLocalDataSource>((ref) {
  return StudentsLocalDataSource(ref.watch(databaseProvider));
});

final psychDataSourceProvider = Provider<PsychLocalDataSource>((ref) {
  return PsychLocalDataSource(ref.watch(databaseProvider));
});

final counselingDataSourceProvider = Provider<CounselingLocalDataSource>((ref) {
  return CounselingLocalDataSource(ref.watch(databaseProvider));
});

final backupDataSourceProvider = Provider<BackupDataSource>((ref) {
  final ds = BackupDataSource(ref.watch(databaseProvider));
  ref.onDispose(ds.cancelSchedule);
  return ds;
});
