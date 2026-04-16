// Web stub — file I/O is not available in the browser.
// Backup export/restore on web uses browser download/upload instead.

Future<String> resolveBackupDir(String? custom) async => '';

Future<String> writeBackupFile(String dir, String stamp, String content) async =>
    throw UnsupportedError('File system not available on web. Use downloadBackup().');

Future<String> readBackupFile(String filePath) async =>
    throw UnsupportedError('File system not available on web.');

Future<bool> backupFileExists(String filePath) async => false;

Future<void> purgeOldBackupFiles(String dir, int retentionDays) async {}

Future<List<String>> listBackupFiles(String dir) async => [];

Future<Map<String, dynamic>> getFileInfo(String filePath) async => {};
