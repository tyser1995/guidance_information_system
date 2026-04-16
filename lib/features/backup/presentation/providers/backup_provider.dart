import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../domain/entities/backup_settings_entity.dart';

// ─── Settings ─────────────────────────────────────────────────────────────────

final backupSettingsProvider =
    FutureProvider<BackupSettingsEntity?>((ref) async {
  final ds = ref.watch(backupDataSourceProvider);
  final row = await ds.getSettings();
  if (row == null) return null;
  return _mapToEntity(row);
});

// ─── Backup list (files) ──────────────────────────────────────────────────────

final backupFilesProvider = FutureProvider<List<String>>((ref) async {
  final ds = ref.watch(backupDataSourceProvider);
  final settings = await ds.getSettings();
  return ds.listBackups(settings?.backupPath);
});

// ─── Backup operation state ───────────────────────────────────────────────────

enum BackupOpStatus { idle, running, success, failure }

class BackupOpState {
  final BackupOpStatus status;
  final String? message;
  final String? filePath;

  const BackupOpState({
    this.status = BackupOpStatus.idle,
    this.message,
    this.filePath,
  });
}

class BackupNotifier extends Notifier<BackupOpState> {
  @override
  BackupOpState build() => const BackupOpState();

  Future<void> exportNow() async {
    state = const BackupOpState(status: BackupOpStatus.running);
    try {
      final ds = ref.read(backupDataSourceProvider);
      final settings = await ds.getSettings();
      final path = await ds.exportToJson(settings?.backupPath);
      ref.invalidate(backupFilesProvider);
      ref.invalidate(backupSettingsProvider);
      state = BackupOpState(
        status: BackupOpStatus.success,
        message: 'Backup saved',
        filePath: path,
      );
    } catch (e) {
      state = BackupOpState(
        status: BackupOpStatus.failure,
        message: 'Export failed: $e',
      );
    }
  }

  Future<void> importFile(String filePath) async {
    state = const BackupOpState(
        status: BackupOpStatus.running, message: 'Importing...');
    try {
      final ds = ref.read(backupDataSourceProvider);
      final result = await ds.importFromJson(filePath);
      if (result.success) {
        state = BackupOpState(
          status: BackupOpStatus.success,
          message:
              'Import complete: ${result.studentsCount} students, ${result.usersCount} users restored',
        );
      } else {
        state = BackupOpState(
          status: BackupOpStatus.failure,
          message: result.errorMessage,
        );
      }
    } catch (e) {
      state = BackupOpState(
        status: BackupOpStatus.failure,
        message: 'Import failed: $e',
      );
    }
  }

  Future<void> saveSettings({
    required String schedule,
    required String backupTime,
    required int retentionDays,
    String? backupPath,
  }) async {
    try {
      final ds = ref.read(backupDataSourceProvider);
      final existing = await ds.getSettings();
      await ds.saveSettings(BackupSettingsTableCompanion.insert(
        id: existing?.id ?? 'backup-settings-001',
        schedule: schedule,
        backupTime: Value(backupTime),
        retentionDays: Value(retentionDays),
        backupPath: Value(backupPath),
      ));
      ref.invalidate(backupSettingsProvider);

      // Apply schedule
      ds.cancelSchedule();
      if (schedule != 'disabled') {
        ds.scheduleBackup(
          schedule: schedule,
          backupTime: backupTime,
          customDir: backupPath,
        );
      }
      state = const BackupOpState(
          status: BackupOpStatus.success, message: 'Settings saved');
    } catch (e) {
      state = BackupOpState(
          status: BackupOpStatus.failure, message: 'Failed to save: $e');
    }
  }

  Future<void> purgeOldBackups() async {
    try {
      final ds = ref.read(backupDataSourceProvider);
      final settings = await ds.getSettings();
      await ds.purgeOldBackups(
          settings?.backupPath, settings?.retentionDays ?? 30);
      ref.invalidate(backupFilesProvider);
      state = const BackupOpState(
          status: BackupOpStatus.success, message: 'Old backups purged');
    } catch (e) {
      state = BackupOpState(
          status: BackupOpStatus.failure, message: 'Purge failed: $e');
    }
  }

  void reset() => state = const BackupOpState();
}

final backupNotifierProvider =
    NotifierProvider<BackupNotifier, BackupOpState>(BackupNotifier.new);

BackupSettingsEntity _mapToEntity(BackupSettingsTableData d) =>
    BackupSettingsEntity(
      id: d.id,
      schedule: d.schedule,
      backupTime: d.backupTime,
      retentionDays: d.retentionDays,
      backupPath: d.backupPath,
      lastBackupAt: d.lastBackupAt,
      lastBackupFile: d.lastBackupFile,
      lastBackupSuccess: d.lastBackupSuccess,
      lastBackupError: d.lastBackupError,
    );
