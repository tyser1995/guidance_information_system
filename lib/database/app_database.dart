import 'package:drift/drift.dart';

import '../core/utils/password_hasher.dart';
import 'connection/connection.dart';
import 'tables/users_table.dart';
import 'tables/students_table.dart';
import 'tables/psychological_tests_table.dart';
import 'tables/counseling_sessions_table.dart';
import 'tables/cumulative_records_table.dart';
import 'tables/academic_records_table.dart';
import 'tables/backup_settings_table.dart';
import 'tables/audit_logs_table.dart';
import 'tables/medical_history_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    UsersTable,
    StudentsTable,
    PsychologicalTestsTable,
    CounselingSessionsTable,
    CumulativeRecordsTable,
    AcademicRecordsTable,
    BackupSettingsTable,
    AuditLogsTable,
    MedicalHistoryTable,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(openConnection());

  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();
          await _seedDefaultData();
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.addColumn(
                studentsTable, studentsTable.profileImageUrl);
            await m.createTable(medicalHistoryTable);
          }
        },
      );

  Future<void> _seedDefaultData() async {
    // Default super_admin account — password: Admin@123
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hash('Admin@123', salt);

    await into(usersTable).insert(
      UsersTableCompanion.insert(
        id: 'super-admin-001',
        username: 'admin',
        passwordHash: hash,
        salt: Value(salt),
        role: 'super_admin',
        fullName: 'System Administrator',
        email: const Value('admin@gis.edu.ph'),
        isActive: const Value(true),
        createdAt: Value(DateTime.now()),
      ),
    );

    // Default backup settings
    await into(backupSettingsTable).insert(
      BackupSettingsTableCompanion.insert(
        id: 'backup-settings-001',
        schedule: 'disabled',
        backupTime: const Value('02:00'),
        retentionDays: const Value(30),
        backupPath: const Value(''),
      ),
    );
  }
}
