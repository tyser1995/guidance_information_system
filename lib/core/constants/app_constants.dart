abstract class AppConstants {
  static const String appName = 'Guidance Information System';
  static const String appVersion = '1.0.0';
  static const String dbName = 'gis_database.db';
  static const String backupDir = 'gis_backups';
  static const int pageSize = 15;
  static const int maxLoginAttempts = 5;
  static const Duration sessionTimeout = Duration(hours: 8);
}

abstract class RoleConstants {
  static const String superAdmin = 'super_admin';
  static const String counselor = 'counselor';
  static const String staff = 'staff';

  static const List<String> all = [superAdmin, counselor, staff];

  static String label(String role) => switch (role) {
        superAdmin => 'Super Administrator',
        counselor => 'Guidance Counselor',
        staff => 'Staff',
        _ => role,
      };
}

abstract class BackupSchedule {
  static const String daily = 'daily';
  static const String weekly = 'weekly';
  static const String disabled = 'disabled';
}

abstract class StudentType {
  static const String freshman = 'freshman';
  static const String transferee = 'transferee';
  static const String shiftee = 'shiftee';
  static const String returning = 'returning';

  static const List<String> all = [freshman, transferee, shiftee, returning];

  static String label(String type) => switch (type) {
        freshman => 'Freshman',
        transferee => 'Transferee',
        shiftee => 'Shiftee',
        returning => 'Returning Student',
        _ => type,
      };
}

abstract class CounselingStatus {
  static const String scheduled = 'scheduled';
  static const String completed = 'completed';
  static const String cancelled = 'cancelled';
  static const String followUp = 'follow_up';
}

abstract class PsychTestStatus {
  static const String pending = 'pending';
  static const String completed = 'completed';
  static const String interpreted = 'interpreted';
}

abstract class CasScale {
  static const String normal = 'normal';
  static const String mild = 'mild';
  static const String moderate = 'moderate';
  static const String severe = 'severe';
  static const String verySevere = 'very_severe';

  static String label(String scale) => switch (scale) {
        normal => 'Normal',
        mild => 'Mild',
        moderate => 'Moderate',
        severe => 'Severe',
        verySevere => 'Very Severe',
        _ => scale,
      };
}

abstract class StorageKeys {
  static const String currentUserId = 'current_user_id';
  static const String sessionToken = 'session_token';
  static const String sessionExpiry = 'session_expiry';
  static const String backupSchedule = 'backup_schedule';
  static const String lastBackupTime = 'last_backup_time';
}
