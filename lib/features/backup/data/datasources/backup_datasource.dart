import 'dart:convert';
import 'dart:async';
import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/utils/json_sanitizer.dart';
import '../../../../database/app_database.dart';
import 'backup_io_stub.dart'
    if (dart.library.io) 'backup_io.dart'
    if (dart.library.html) 'backup_io_web.dart';

class BackupDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();
  Timer? _scheduleTimer;

  BackupDataSource(this._db);

  // ─── Settings ────────────────────────────────────────────────────────────

  Future<BackupSettingsTableData?> getSettings() async {
    return (_db.select(_db.backupSettingsTable)).getSingleOrNull();
  }

  Future<void> saveSettings(BackupSettingsTableCompanion companion) async {
    await _db.into(_db.backupSettingsTable).insertOnConflictUpdate(companion);
  }

  // ─── Export ───────────────────────────────────────────────────────────────

  /// Exports entire database to JSON. Returns the file path on success.
  Future<String> exportToJson(String? customDir) async {
    AppLogger.info('Starting JSON export...');

    final dir = await resolveBackupDir(customDir);
    final stamp = DateFormatter.toFileStamp(DateTime.now());

    final payload = await _buildExportPayload();
    final jsonStr = const JsonEncoder.withIndent('  ').convert(payload);

    final filePath = await writeBackupFile(dir, stamp, jsonStr);
    AppLogger.info('Export complete: $filePath');

    await _updateLastBackup(filePath, success: true);
    return filePath;
  }

  /// Returns the JSON string of a full export (used by web download).
  Future<String> exportToJsonString() async {
    final payload = await _buildExportPayload();
    return const JsonEncoder.withIndent('  ').convert(payload);
  }

  Future<Map<String, dynamic>> _buildExportPayload() async {
    final users = await _db.select(_db.usersTable).get();
    final students = await _db.select(_db.studentsTable).get();
    final tests = await _db.select(_db.psychologicalTestsTable).get();
    final sessions = await _db.select(_db.counselingSessionsTable).get();
    final cumulative = await _db.select(_db.cumulativeRecordsTable).get();
    final academic = await _db.select(_db.academicRecordsTable).get();

    return {
      'version': '1.0',
      'exportedAt': DateTime.now().toIso8601String(),
      'users': users.map(_userToMap).toList(),
      'students': students.map(_studentToMap).toList(),
      'psychologicalTests': tests.map(_testToMap).toList(),
      'counselingSessions': sessions.map(_sessionToMap).toList(),
      'cumulativeRecords': cumulative.map(_cumulativeToMap).toList(),
      'academicRecords': academic.map(_academicToMap).toList(),
    };
  }

  // ─── Import ───────────────────────────────────────────────────────────────

  /// Validates then imports JSON backup. Runs inside a transaction.
  Future<ImportResult> importFromJson(String filePath) async {
    AppLogger.info('Starting JSON import from: $filePath');

    if (!await backupFileExists(filePath)) {
      return ImportResult.failure('File not found: $filePath');
    }

    final raw = await readBackupFile(filePath);
    Map<String, dynamic> json;
    try {
      json = jsonDecode(raw) as Map<String, dynamic>;
    } catch (e) {
      return ImportResult.failure('Invalid JSON format: $e');
    }

    final validated = JsonSanitizer.validateBackup(json);
    if (validated == null) {
      return ImportResult.failure(
          'Backup file is invalid or incompatible version');
    }

    try {
      await _db.transaction(() async {
        await _importUsers(validated['users'] as List);
        await _importStudents(validated['students'] as List);
        await _importTests(validated['psychologicalTests'] as List);
        await _importSessions(validated['counselingSessions'] as List);
        await _importCumulative(validated['cumulativeRecords'] as List);
        await _importAcademic(validated['academicRecords'] as List);
      });

      AppLogger.info('Import complete.');
      return ImportResult.success(
        usersCount: (validated['users'] as List).length,
        studentsCount: (validated['students'] as List).length,
      );
    } catch (e, stack) {
      AppLogger.error('Import failed', e, stack);
      return ImportResult.failure('Import failed: $e');
    }
  }

  // ─── Scheduled backup ─────────────────────────────────────────────────────

  void scheduleBackup({
    required String schedule,
    required String backupTime,
    String? customDir,
  }) {
    _scheduleTimer?.cancel();
    if (schedule == 'disabled') return;

    final parts = backupTime.split(':');
    final targetHour = int.tryParse(parts[0]) ?? 2;
    final targetMin = int.tryParse(parts.length > 1 ? parts[1] : '0') ?? 0;

    final now = DateTime.now();
    var next = DateTime(now.year, now.month, now.day, targetHour, targetMin);
    if (next.isBefore(now)) {
      next = next.add(schedule == 'daily'
          ? const Duration(days: 1)
          : const Duration(days: 7));
    }

    final delay = next.difference(now);
    _scheduleTimer = Timer(delay, () async {
      try {
        await exportToJson(customDir);
        AppLogger.info('Scheduled backup completed.');
      } catch (e, s) {
        AppLogger.error('Scheduled backup failed', e, s);
        await _updateLastBackup('', success: false, error: e.toString());
      }
      // Re-schedule
      scheduleBackup(
          schedule: schedule,
          backupTime: backupTime,
          customDir: customDir);
    });

    AppLogger.info(
        'Next backup scheduled at: ${next.toIso8601String()} (${delay.inMinutes} min from now)');
  }

  void cancelSchedule() {
    _scheduleTimer?.cancel();
    _scheduleTimer = null;
  }

  // ─── Housekeeping ─────────────────────────────────────────────────────────

  Future<void> purgeOldBackups(String? dir, int retentionDays) async {
    if (retentionDays <= 0) return;
    final backupDir = await resolveBackupDir(dir);
    await purgeOldBackupFiles(backupDir, retentionDays);
  }

  Future<List<String>> listBackups(String? dir) async {
    final backupDir = await resolveBackupDir(dir);
    return listBackupFiles(backupDir);
  }

  Future<void> _updateLastBackup(String filePath,
      {required bool success, String? error}) async {
    final settings = await getSettings();
    if (settings == null) return;
    await (_db.update(_db.backupSettingsTable)
          ..where((t) => t.id.equals(settings.id)))
        .write(BackupSettingsTableCompanion(
      lastBackupAt: Value(DateTime.now()),
      lastBackupFile: Value(filePath),
      lastBackupSuccess: Value(success),
      lastBackupError: Value(error),
    ));
  }

  // ─── Serializers ──────────────────────────────────────────────────────────

  Map<String, dynamic> _userToMap(UsersTableData u) => {
        'id': u.id,
        'username': u.username,
        'passwordHash': u.passwordHash,
        'salt': u.salt,
        'role': u.role,
        'fullName': u.fullName,
        'email': u.email,
        'college': u.college,
        'isActive': u.isActive,
        'createdAt': u.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _studentToMap(StudentsTableData s) => {
        'id': s.id,
        'studentId': s.studentId,
        'firstName': s.firstName,
        'middleName': s.middleName,
        'lastName': s.lastName,
        'suffix': s.suffix,
        'gender': s.gender,
        'birthDate': s.birthDate?.toIso8601String(),
        'birthPlace': s.birthPlace,
        'address': s.address,
        'phone': s.phone,
        'email': s.email,
        'religion': s.religion,
        'nationality': s.nationality,
        'college': s.college,
        'course': s.course,
        'yearLevel': s.yearLevel,
        'studentType': s.studentType,
        'status': s.status,
        'fatherName': s.fatherName,
        'fatherOccupation': s.fatherOccupation,
        'motherName': s.motherName,
        'motherOccupation': s.motherOccupation,
        'parentAddress': s.parentAddress,
        'parentPhone': s.parentPhone,
        'emergencyContact': s.emergencyContact,
        'emergencyRelation': s.emergencyRelation,
        'emergencyPhone': s.emergencyPhone,
        'hasCumulativeRecord': s.hasCumulativeRecord,
        'hasPsychTest': s.hasPsychTest,
        'counselorId': s.counselorId,
        'remarks': s.remarks,
        'enrolledAt': s.enrolledAt?.toIso8601String(),
        'createdAt': s.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _testToMap(PsychologicalTestsTableData t) => {
        'id': t.id,
        'studentId': t.studentId,
        'testType': t.testType,
        'schoolYear': t.schoolYear,
        'semester': t.semester,
        'status': t.status,
        'testDate': t.testDate?.toIso8601String(),
        'interpretedAt': t.interpretedAt?.toIso8601String(),
        'rawScores': t.rawScores,
        'anxietyLevel': t.anxietyLevel,
        'depressionLevel': t.depressionLevel,
        'stressLevel': t.stressLevel,
        'selfEsteemLevel': t.selfEsteemLevel,
        'totalScore': t.totalScore,
        'overallInterpretation': t.overallInterpretation,
        'casScale': t.casScale,
        'needsCounseling': t.needsCounseling,
        'administeredBy': t.administeredBy,
        'interpretedBy': t.interpretedBy,
        'remarks': t.remarks,
        'createdAt': t.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _sessionToMap(CounselingSessionsTableData s) => {
        'id': s.id,
        'studentId': s.studentId,
        'counselorId': s.counselorId,
        'sessionType': s.sessionType,
        'concern': s.concern,
        'sessionDate': s.sessionDate,
        'startTime': s.startTime,
        'endTime': s.endTime,
        'status': s.status,
        'notes': s.notes,
        'interventions': s.interventions,
        'recommendations': s.recommendations,
        'requiresFollowUp': s.requiresFollowUp,
        'followUpDate': s.followUpDate,
        'sessionNumber': s.sessionNumber,
        'createdAt': s.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _cumulativeToMap(CumulativeRecordsTableData c) => {
        'id': c.id,
        'studentId': c.studentId,
        'submittedAt': c.submittedAt?.toIso8601String(),
        'submittedTo': c.submittedTo,
        'isComplete': c.isComplete,
        'missingFields': c.missingFields,
        'notes': c.notes,
        'createdAt': c.createdAt.toIso8601String(),
      };

  Map<String, dynamic> _academicToMap(AcademicRecordsTableData a) => {
        'id': a.id,
        'studentId': a.studentId,
        'schoolYear': a.schoolYear,
        'semester': a.semester,
        'yearLevel': a.yearLevel,
        'gwa': a.gwa,
        'status': a.status,
        'isProbationary': a.isProbationary,
        'unitsEnrolled': a.unitsEnrolled,
        'unitsPassed': a.unitsPassed,
        'remarks': a.remarks,
        'createdAt': a.createdAt.toIso8601String(),
      };

  // ─── Import helpers ───────────────────────────────────────────────────────

  Future<void> _importUsers(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.usersTable).insertOnConflictUpdate(
            UsersTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              username: JsonSanitizer.sanitizeString(m['username']),
              passwordHash: JsonSanitizer.sanitizeString(m['passwordHash']),
              salt: Value(JsonSanitizer.sanitizeString(m['salt'])),
              role: JsonSanitizer.sanitizeString(m['role']),
              fullName: JsonSanitizer.sanitizeString(m['fullName']),
              email: Value(m['email'] as String?),
              college: Value(m['college'] as String?),
              isActive: Value(JsonSanitizer.sanitizeBool(m['isActive'])),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }

  Future<void> _importStudents(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.studentsTable).insertOnConflictUpdate(
            StudentsTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              studentId: JsonSanitizer.sanitizeString(m['studentId']),
              firstName: JsonSanitizer.sanitizeString(m['firstName']),
              lastName: JsonSanitizer.sanitizeString(m['lastName']),
              gender: JsonSanitizer.sanitizeString(m['gender']),
              college: JsonSanitizer.sanitizeString(m['college']),
              course: JsonSanitizer.sanitizeString(m['course']),
              yearLevel: JsonSanitizer.sanitizeString(m['yearLevel']),
              studentType: JsonSanitizer.sanitizeString(m['studentType']),
              middleName: Value(m['middleName'] as String?),
              suffix: Value(m['suffix'] as String?),
              birthDate: Value(JsonSanitizer.sanitizeDateTime(m['birthDate'])),
              birthPlace: Value(m['birthPlace'] as String?),
              address: Value(m['address'] as String?),
              phone: Value(m['phone'] as String?),
              email: Value(m['email'] as String?),
              religion: Value(m['religion'] as String?),
              nationality: Value(JsonSanitizer.sanitizeString(m['nationality'])),
              status: Value(JsonSanitizer.sanitizeString(m['status'])),
              fatherName: Value(m['fatherName'] as String?),
              fatherOccupation: Value(m['fatherOccupation'] as String?),
              motherName: Value(m['motherName'] as String?),
              motherOccupation: Value(m['motherOccupation'] as String?),
              parentAddress: Value(m['parentAddress'] as String?),
              parentPhone: Value(m['parentPhone'] as String?),
              emergencyContact: Value(m['emergencyContact'] as String?),
              emergencyRelation: Value(m['emergencyRelation'] as String?),
              emergencyPhone: Value(m['emergencyPhone'] as String?),
              hasCumulativeRecord: Value(JsonSanitizer.sanitizeBool(m['hasCumulativeRecord'])),
              hasPsychTest: Value(JsonSanitizer.sanitizeBool(m['hasPsychTest'])),
              counselorId: Value(m['counselorId'] as String?),
              remarks: Value(m['remarks'] as String?),
              enrolledAt: Value(JsonSanitizer.sanitizeDateTime(m['enrolledAt'])),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }

  Future<void> _importTests(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.psychologicalTestsTable).insertOnConflictUpdate(
            PsychologicalTestsTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              studentId: JsonSanitizer.sanitizeString(m['studentId']),
              testType: JsonSanitizer.sanitizeString(m['testType']),
              schoolYear: JsonSanitizer.sanitizeString(m['schoolYear']),
              semester: JsonSanitizer.sanitizeString(m['semester']),
              status: Value(JsonSanitizer.sanitizeString(m['status'])),
              testDate: Value(JsonSanitizer.sanitizeDateTime(m['testDate'])),
              interpretedAt: Value(JsonSanitizer.sanitizeDateTime(m['interpretedAt'])),
              rawScores: Value(m['rawScores'] as String?),
              anxietyLevel: Value(m['anxietyLevel'] as String?),
              depressionLevel: Value(m['depressionLevel'] as String?),
              stressLevel: Value(m['stressLevel'] as String?),
              selfEsteemLevel: Value(m['selfEsteemLevel'] as String?),
              totalScore: Value(JsonSanitizer.sanitizeDouble(m['totalScore'])),
              overallInterpretation: Value(m['overallInterpretation'] as String?),
              casScale: Value(m['casScale'] as String?),
              needsCounseling: Value(JsonSanitizer.sanitizeBool(m['needsCounseling'])),
              administeredBy: Value(m['administeredBy'] as String?),
              interpretedBy: Value(m['interpretedBy'] as String?),
              remarks: Value(m['remarks'] as String?),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }

  Future<void> _importSessions(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.counselingSessionsTable).insertOnConflictUpdate(
            CounselingSessionsTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              studentId: JsonSanitizer.sanitizeString(m['studentId']),
              counselorId: JsonSanitizer.sanitizeString(m['counselorId']),
              sessionType: JsonSanitizer.sanitizeString(m['sessionType']),
              concern: JsonSanitizer.sanitizeString(m['concern']),
              sessionDate: JsonSanitizer.sanitizeString(m['sessionDate']),
              status: Value(JsonSanitizer.sanitizeString(m['status'])),
              startTime: Value(m['startTime'] as String?),
              endTime: Value(m['endTime'] as String?),
              notes: Value(m['notes'] as String?),
              interventions: Value(m['interventions'] as String?),
              recommendations: Value(m['recommendations'] as String?),
              requiresFollowUp: Value(JsonSanitizer.sanitizeBool(m['requiresFollowUp'])),
              followUpDate: Value(m['followUpDate'] as String?),
              sessionNumber: Value(JsonSanitizer.sanitizeInt(m['sessionNumber']) ?? 1),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }

  Future<void> _importCumulative(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.cumulativeRecordsTable).insertOnConflictUpdate(
            CumulativeRecordsTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              studentId: JsonSanitizer.sanitizeString(m['studentId']),
              submittedAt: Value(JsonSanitizer.sanitizeDateTime(m['submittedAt'])),
              submittedTo: Value(m['submittedTo'] as String?),
              isComplete: Value(JsonSanitizer.sanitizeBool(m['isComplete'])),
              missingFields: Value(m['missingFields'] as String?),
              notes: Value(m['notes'] as String?),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }

  Future<void> _importAcademic(List data) async {
    for (final item in data) {
      final m = item as Map<String, dynamic>;
      await _db.into(_db.academicRecordsTable).insertOnConflictUpdate(
            AcademicRecordsTableCompanion.insert(
              id: JsonSanitizer.sanitizeString(m['id']),
              studentId: JsonSanitizer.sanitizeString(m['studentId']),
              schoolYear: JsonSanitizer.sanitizeString(m['schoolYear']),
              semester: JsonSanitizer.sanitizeString(m['semester']),
              yearLevel: JsonSanitizer.sanitizeString(m['yearLevel']),
              gwa: Value(JsonSanitizer.sanitizeDouble(m['gwa'])),
              status: Value(JsonSanitizer.sanitizeString(m['status'])),
              isProbationary: Value(JsonSanitizer.sanitizeBool(m['isProbationary'])),
              unitsEnrolled: Value(JsonSanitizer.sanitizeInt(m['unitsEnrolled']) ?? 0),
              unitsPassed: Value(JsonSanitizer.sanitizeInt(m['unitsPassed']) ?? 0),
              remarks: Value(m['remarks'] as String?),
              createdAt: Value(JsonSanitizer.sanitizeDateTime(m['createdAt']) ?? DateTime.now()),
            ),
          );
    }
  }
}

class ImportResult {
  final bool success;
  final String? errorMessage;
  final int usersCount;
  final int studentsCount;

  const ImportResult._({
    required this.success,
    this.errorMessage,
    this.usersCount = 0,
    this.studentsCount = 0,
  });

  factory ImportResult.success({
    required int usersCount,
    required int studentsCount,
  }) =>
      ImportResult._(
        success: true,
        usersCount: usersCount,
        studentsCount: studentsCount,
      );

  factory ImportResult.failure(String message) =>
      ImportResult._(success: false, errorMessage: message);
}
