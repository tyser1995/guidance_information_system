import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/backup_provider.dart';

class BackupScreen extends ConsumerWidget {
  const BackupScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSuperAdmin = ref.watch(isSuperAdminProvider);

    if (!isSuperAdmin) {
      return Scaffold(
        appBar: AppBar(title: const Text('Backup & Restore')),
        body: const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.lock, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text('Access restricted to Super Admin only',
                  style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(title: const Text('Backup & Restore')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: const [
                  _BackupSettingsCard(),
                  SizedBox(height: 16),
                  _BackupFilesCard(),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                children: const [
                  _ManualBackupCard(),
                  SizedBox(height: 16),
                  _RestoreCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Settings card ────────────────────────────────────────────────────────────

class _BackupSettingsCard extends ConsumerStatefulWidget {
  const _BackupSettingsCard();

  @override
  ConsumerState<_BackupSettingsCard> createState() =>
      _BackupSettingsCardState();
}

class _BackupSettingsCardState extends ConsumerState<_BackupSettingsCard> {
  String _schedule = 'disabled';
  String _backupTime = '02:00';
  int _retentionDays = 30;
  String? _backupPath;
  bool _initialized = false;

  @override
  Widget build(BuildContext context) {
    final settingsAsync = ref.watch(backupSettingsProvider);
    final opState = ref.watch(backupNotifierProvider);

    return settingsAsync.when(
      loading: () => const Card(
          child: Padding(
              padding: EdgeInsets.all(20),
              child: CircularProgressIndicator())),
      error: (e, _) => Card(child: Text('Error: $e')),
      data: (settings) {
        if (!_initialized && settings != null) {
          _schedule = settings.schedule;
          _backupTime = settings.backupTime;
          _retentionDays = settings.retentionDays;
          _backupPath = settings.backupPath;
          _initialized = true;
        }

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.schedule,
                        color: AppTheme.primaryColor, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Scheduled Backup',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const Spacer(),
                    if (settings?.lastBackupAt != null)
                      Text(
                        'Last: ${DateFormatter.formatDateTime(settings!.lastBackupAt)}',
                        style: TextStyle(
                            fontSize: 12, color: Colors.grey[600]),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Row(children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _schedule,
                      decoration: const InputDecoration(labelText: 'Schedule'),
                      items: const [
                        DropdownMenuItem(
                            value: 'disabled', child: Text('Disabled')),
                        DropdownMenuItem(
                            value: 'daily', child: Text('Daily')),
                        DropdownMenuItem(
                            value: 'weekly', child: Text('Weekly')),
                      ],
                      onChanged: (v) => setState(() => _schedule = v!),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 140,
                    child: TextFormField(
                      initialValue: _backupTime,
                      decoration: const InputDecoration(
                          labelText: 'Time (HH:MM)'),
                      onChanged: (v) => _backupTime = v,
                      enabled: _schedule != 'disabled',
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 120,
                    child: TextFormField(
                      initialValue: '$_retentionDays',
                      decoration: const InputDecoration(
                          labelText: 'Retain (days)'),
                      keyboardType: TextInputType.number,
                      onChanged: (v) =>
                          _retentionDays = int.tryParse(v) ?? 30,
                    ),
                  ),
                ]),
                const SizedBox(height: 12),
                Row(children: [
                  Expanded(
                    child: TextFormField(
                      initialValue: _backupPath ?? '',
                      decoration: const InputDecoration(
                          labelText: 'Backup Directory (optional)'),
                      onChanged: (v) =>
                          _backupPath = v.isEmpty ? null : v,
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.folder_open),
                    onPressed: () async {
                      final dir = await FilePicker.platform
                          .getDirectoryPath(dialogTitle: 'Select backup folder');
                      if (dir != null) {
                        setState(() => _backupPath = dir);
                      }
                    },
                    tooltip: 'Browse',
                  ),
                ]),
                const SizedBox(height: 16),
                if (settings?.isEnabled == true)
                  _StatusRow(
                    label: 'Last backup',
                    value: DateFormatter.formatDateTime(settings!.lastBackupAt),
                    success: settings.lastBackupSuccess,
                    error: settings.lastBackupError,
                  ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton.icon(
                      onPressed: opState.status == BackupOpStatus.running
                          ? null
                          : () {
                              ref.read(backupNotifierProvider.notifier).saveSettings(
                                    schedule: _schedule,
                                    backupTime: _backupTime,
                                    retentionDays: _retentionDays,
                                    backupPath: _backupPath,
                                  );
                            },
                      icon: const Icon(Icons.save, size: 18),
                      label: const Text('Save Settings'),
                    ),
                  ],
                ),
                _OpFeedback(opState),
              ],
            ),
          ),
        );
      },
    );
  }
}

// ─── Manual backup ─────────────────────────────────────────────────────────────

class _ManualBackupCard extends ConsumerWidget {
  const _ManualBackupCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opState = ref.watch(backupNotifierProvider);
    final isRunning = opState.status == BackupOpStatus.running;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.backup,
                    color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Manual Backup',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              'Export the entire database to a JSON file. The file will be saved to your configured backup directory.',
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isRunning
                    ? null
                    : () {
                        ref
                            .read(backupNotifierProvider.notifier)
                            .exportNow();
                      },
                icon: isRunning
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.cloud_download, size: 18),
                label: Text(isRunning ? 'Exporting...' : 'Export Now'),
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14)),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: isRunning
                    ? null
                    : () => ref
                        .read(backupNotifierProvider.notifier)
                        .purgeOldBackups(),
                icon: const Icon(Icons.cleaning_services, size: 18),
                label: const Text('Purge Old Backups'),
              ),
            ),
            _OpFeedback(opState),
          ],
        ),
      ),
    );
  }
}

// ─── Restore card ─────────────────────────────────────────────────────────────

class _RestoreCard extends ConsumerWidget {
  const _RestoreCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final opState = ref.watch(backupNotifierProvider);
    final isRunning = opState.status == BackupOpStatus.running;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.restore, color: Colors.orange, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Restore from Backup',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange[50],
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.orange[200]!),
              ),
              child: Row(
                children: [
                  const Icon(Icons.warning_amber,
                      color: Colors.orange, size: 18),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Restoring will merge data from the backup file. Existing records with matching IDs will be overwritten.',
                      style: TextStyle(fontSize: 12, color: Colors.orange),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: isRunning
                    ? null
                    : () async {
                        final result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowedExtensions: ['json'],
                          dialogTitle: 'Select backup file',
                        );
                        if (result?.files.single.path != null) {
                          final path = result!.files.single.path!;
                          if (!context.mounted) return;
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Confirm Restore'),
                              content: Text(
                                  'Import data from:\n${path.split('/').last}\n\nThis will overwrite matching records.'),
                              actions: [
                                TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text('Cancel')),
                                FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    style: FilledButton.styleFrom(
                                        backgroundColor: Colors.orange),
                                    child: const Text('Restore')),
                              ],
                            ),
                          );
                          if (ok == true) {
                            await ref
                                .read(backupNotifierProvider.notifier)
                                .importFile(path);
                          }
                        }
                      },
                icon: isRunning
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2))
                    : const Icon(Icons.upload_file, size: 18),
                label: Text(isRunning ? 'Restoring...' : 'Select File & Restore'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
            _OpFeedback(opState),
          ],
        ),
      ),
    );
  }
}

// ─── Backup files list ────────────────────────────────────────────────────────

class _BackupFilesCard extends ConsumerWidget {
  const _BackupFilesCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesAsync = ref.watch(backupFilesProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.folder, color: AppTheme.primaryColor, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Backup Files',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.refresh, size: 18),
                  onPressed: () => ref.invalidate(backupFilesProvider),
                  tooltip: 'Refresh',
                ),
              ],
            ),
            const SizedBox(height: 12),
            filesAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
              data: (files) {
                if (files.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: Text('No backup files found',
                          style: TextStyle(color: Colors.grey)),
                    ),
                  );
                }
                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: files.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final path = files[i];
                    final name = path.contains('/')
                        ? path.split('/').last
                        : path.contains('\\')
                            ? path.split('\\').last
                            : path;
                    return ListTile(
                      dense: true,
                      leading: const Icon(Icons.description,
                          color: AppTheme.primaryColor, size: 18),
                      title: Text(name,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w500)),
                      subtitle: Text(path,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontSize: 11)),
                      trailing: IconButton(
                        icon: const Icon(Icons.restore,
                            size: 16, color: Colors.orange),
                        onPressed: () async {
                          final ok = await showDialog<bool>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: const Text('Restore from this backup?'),
                              content: Text(name),
                              actions: [
                                TextButton(
                                    onPressed: () =>
                                        Navigator.pop(context, false),
                                    child: const Text('Cancel')),
                                FilledButton(
                                    onPressed: () =>
                                        Navigator.pop(context, true),
                                    style: FilledButton.styleFrom(
                                        backgroundColor: Colors.orange),
                                    child: const Text('Restore')),
                              ],
                            ),
                          );
                          if (ok == true) {
                            await ref
                                .read(backupNotifierProvider.notifier)
                                .importFile(path);
                          }
                        },
                        tooltip: 'Restore this backup',
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Helpers ──────────────────────────────────────────────────────────────────

class _StatusRow extends StatelessWidget {
  final String label;
  final String value;
  final bool success;
  final String? error;

  const _StatusRow({
    required this.label,
    required this.value,
    required this.success,
    this.error,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(success ? Icons.check_circle : Icons.error,
            size: 16,
            color: success ? Colors.green : Colors.red),
        const SizedBox(width: 6),
        Text('$label: $value',
            style: const TextStyle(fontSize: 12)),
        if (!success && error != null) ...[
          const SizedBox(width: 8),
          Expanded(
              child: Text(error!,
                  style: const TextStyle(
                      fontSize: 11, color: Colors.red),
                  overflow: TextOverflow.ellipsis)),
        ],
      ],
    );
  }
}

class _OpFeedback extends StatelessWidget {
  final BackupOpState state;
  const _OpFeedback(this.state);

  @override
  Widget build(BuildContext context) {
    if (state.status == BackupOpStatus.idle) return const SizedBox.shrink();
    if (state.status == BackupOpStatus.running) {
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Row(
          children: [
            const SizedBox(
                width: 16,
                height: 16,
                child: CircularProgressIndicator(strokeWidth: 2)),
            const SizedBox(width: 8),
            Text(state.message ?? 'Processing...',
                style: const TextStyle(fontSize: 13)),
          ],
        ),
      );
    }
    final isSuccess = state.status == BackupOpStatus.success;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSuccess ? Colors.green[50] : Colors.red[50],
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color: isSuccess ? Colors.green[200]! : Colors.red[200]!),
        ),
        child: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.error,
              size: 16,
              color: isSuccess ? Colors.green : Colors.red,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                state.message ?? '',
                style: TextStyle(
                    fontSize: 12,
                    color: isSuccess ? Colors.green : Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
