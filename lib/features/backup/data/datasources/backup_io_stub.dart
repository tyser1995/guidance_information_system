// Stub — never actually used at runtime; satisfies the Dart analyzer
// when neither dart.library.io nor dart.library.html is available.

Future<String> resolveBackupDir(String? custom) async => '';
Future<String> writeBackupFile(String dir, String stamp, String content) async => '';
Future<String> readBackupFile(String filePath) async => '';
Future<bool> backupFileExists(String filePath) async => false;
Future<void> purgeOldBackupFiles(String dir, int retentionDays) async {}
Future<List<String>> listBackupFiles(String dir) async => [];
Future<Map<String, dynamic>> getFileInfo(String filePath) async => {};
