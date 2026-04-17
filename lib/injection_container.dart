import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/config/db_config_provider.dart';
import 'database/app_database.dart';
import 'features/auth/data/datasources/auth_datasource.dart';
import 'features/auth/data/datasources/auth_local_datasource.dart';
import 'features/auth/data/datasources/auth_remote_datasource.dart';
import 'features/students/data/datasources/student_datasource.dart';
import 'features/students/data/datasources/students_local_datasource.dart';
import 'features/students/data/datasources/students_remote_datasource.dart';
import 'features/psychological/data/datasources/psych_datasource.dart';
import 'features/psychological/data/datasources/psych_local_datasource.dart';
import 'features/psychological/data/datasources/psych_remote_datasource.dart';
import 'features/counseling/data/datasources/counseling_datasource.dart';
import 'features/counseling/data/datasources/counseling_local_datasource.dart';
import 'features/counseling/data/datasources/counseling_remote_datasource.dart';
import 'features/backup/data/datasources/backup_datasource.dart';
import 'features/students/data/datasources/medical_history_local_datasource.dart';

// ─── Database (local SQLite/IndexedDB) ────────────────────────────────────────

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

// ─── Supabase client ─────────────────────────────────────────────────────────

final supabaseClientProvider = Provider<SupabaseClient?>((ref) {
  final cfg = ref.watch(dbConfigProvider).valueOrNull;
  if (cfg == null || !cfg.hasValidCredentials) return null;
  try {
    return Supabase.instance.client;
  } catch (_) {
    return null;
  }
});

// ─── Auth ─────────────────────────────────────────────────────────────────────

final authDataSourceProvider = Provider<AuthDataSource>((ref) {
  final useRemote = ref.watch(useRemoteDbProvider);
  if (useRemote) {
    final client = ref.watch(supabaseClientProvider);
    if (client != null) return AuthRemoteDataSource(client);
  }
  return AuthLocalDataSource(ref.watch(databaseProvider));
});

// ─── Students ─────────────────────────────────────────────────────────────────

final studentsDataSourceProvider = Provider<StudentDataSource>((ref) {
  final useRemote = ref.watch(useRemoteDbProvider);
  if (useRemote) {
    final client = ref.watch(supabaseClientProvider);
    if (client != null) return StudentsRemoteDataSource(client);
  }
  return StudentsLocalDataSource(ref.watch(databaseProvider));
});

// ─── Psychological tests ──────────────────────────────────────────────────────

final psychDataSourceProvider = Provider<PsychDataSource>((ref) {
  final useRemote = ref.watch(useRemoteDbProvider);
  if (useRemote) {
    final client = ref.watch(supabaseClientProvider);
    if (client != null) return PsychRemoteDataSource(client);
  }
  return PsychLocalDataSource(ref.watch(databaseProvider));
});

// ─── Counseling sessions ──────────────────────────────────────────────────────

final counselingDataSourceProvider = Provider<CounselingDataSource>((ref) {
  final useRemote = ref.watch(useRemoteDbProvider);
  if (useRemote) {
    final client = ref.watch(supabaseClientProvider);
    if (client != null) return CounselingRemoteDataSource(client);
  }
  return CounselingLocalDataSource(ref.watch(databaseProvider));
});

// ─── Backup (always local — backups are file-based) ───────────────────────────

final backupDataSourceProvider = Provider<BackupDataSource>((ref) {
  final ds = BackupDataSource(ref.watch(databaseProvider));
  ref.onDispose(ds.cancelSchedule);
  return ds;
});

// ─── Medical history (always local) ──────────────────────────────────────────

final medicalHistoryDataSourceProvider =
    Provider<MedicalHistoryLocalDataSource>((ref) {
  return MedicalHistoryLocalDataSource(ref.watch(databaseProvider));
});
