// Native (dart:io) implementation of file-based backup operations.
// Imported only on non-web platforms via conditional import in backup_datasource.dart.

import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../../../core/utils/app_logger.dart';

Future<String> resolveBackupDir(String? custom) async {
  if (custom != null && custom.isNotEmpty) {
    await Directory(custom).create(recursive: true);
    return custom;
  }
  final docs = await getApplicationDocumentsDirectory();
  final dir = Directory(p.join(docs.path, 'gis_backups'));
  await dir.create(recursive: true);
  return dir.path;
}

Future<String> writeBackupFile(String dir, String stamp, String content) async {
  final file = File(p.join(dir, 'gis_backup_$stamp.json'));
  await file.writeAsString(content, flush: true);
  return file.path;
}

Future<String> readBackupFile(String filePath) async {
  return File(filePath).readAsString();
}

Future<bool> backupFileExists(String filePath) async {
  return File(filePath).exists();
}

Future<void> purgeOldBackupFiles(String dir, int retentionDays) async {
  final d = Directory(dir);
  if (!await d.exists()) return;
  final cutoff = DateTime.now().subtract(Duration(days: retentionDays));
  await for (final entity in d.list()) {
    if (entity is File && p.extension(entity.path) == '.json') {
      final stat = await entity.stat();
      if (stat.modified.isBefore(cutoff)) {
        await entity.delete();
        AppLogger.info('Purged old backup: ${entity.path}');
      }
    }
  }
}

Future<List<String>> listBackupFiles(String dir) async {
  final d = Directory(dir);
  if (!await d.exists()) return [];
  final files = await d
      .list()
      .where((e) => e is File && p.extension(e.path) == '.json')
      .map((e) => e.path)
      .toList();
  files.sort((a, b) => b.compareTo(a));
  return files;
}

Future<Map<String, dynamic>> getFileInfo(String filePath) async {
  final stat = await File(filePath).stat();
  return {
    'size': stat.size,
    'modified': stat.modified.toIso8601String(),
  };
}
