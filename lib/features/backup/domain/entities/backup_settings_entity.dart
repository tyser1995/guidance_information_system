import 'package:equatable/equatable.dart';

class BackupSettingsEntity extends Equatable {
  final String id;
  final String schedule;
  final String backupTime;
  final int retentionDays;
  final String? backupPath;
  final DateTime? lastBackupAt;
  final String? lastBackupFile;
  final bool lastBackupSuccess;
  final String? lastBackupError;

  const BackupSettingsEntity({
    required this.id,
    required this.schedule,
    required this.backupTime,
    required this.retentionDays,
    this.backupPath,
    this.lastBackupAt,
    this.lastBackupFile,
    this.lastBackupSuccess = false,
    this.lastBackupError,
  });

  bool get isEnabled => schedule != 'disabled';
  bool get isDaily => schedule == 'daily';
  bool get isWeekly => schedule == 'weekly';

  BackupSettingsEntity copyWith({
    String? schedule,
    String? backupTime,
    int? retentionDays,
    String? backupPath,
    DateTime? lastBackupAt,
    String? lastBackupFile,
    bool? lastBackupSuccess,
    String? lastBackupError,
  }) {
    return BackupSettingsEntity(
      id: id,
      schedule: schedule ?? this.schedule,
      backupTime: backupTime ?? this.backupTime,
      retentionDays: retentionDays ?? this.retentionDays,
      backupPath: backupPath ?? this.backupPath,
      lastBackupAt: lastBackupAt ?? this.lastBackupAt,
      lastBackupFile: lastBackupFile ?? this.lastBackupFile,
      lastBackupSuccess: lastBackupSuccess ?? this.lastBackupSuccess,
      lastBackupError: lastBackupError ?? this.lastBackupError,
    );
  }

  @override
  List<Object?> get props =>
      [id, schedule, backupTime, retentionDays, lastBackupAt];
}
