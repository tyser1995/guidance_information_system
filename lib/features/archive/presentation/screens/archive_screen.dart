import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../database/app_database.dart';
import '../../../../injection_container.dart';
import '../../../students/presentation/providers/students_provider.dart';

// ─── Provider ────────────────────────────────────────────────────────────────

final archivedStudentsProvider =
    FutureProvider<List<StudentsTableData>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.studentsTable)
        ..where((t) => t.status.isNotValue('active'))
        ..orderBy([(t) => OrderingTerm.asc(t.lastName)]))
      .get();
});

// ─── Screen ──────────────────────────────────────────────────────────────────

class ArchiveScreen extends ConsumerWidget {
  const ArchiveScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(archivedStudentsProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      body: asyncData.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (students) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(count: students.length),
            if (students.isEmpty)
              const Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.archive_outlined,
                          size: 64, color: Colors.grey),
                      SizedBox(height: 12),
                      Text('No archived students',
                          style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: students.length,
                  itemBuilder: (context, i) {
                    final s = students[i];
                    return _ArchiveCard(
                      student: s,
                      onRestore: () async {
                        await (ref
                            .read(databaseProvider)
                            .update(ref.read(databaseProvider).studentsTable)
                          ..where((t) => t.id.equals(s.id)))
                            .write(const StudentsTableCompanion(
                                status: Value('active')));
                        ref.invalidate(archivedStudentsProvider);
                        ref.invalidate(studentsListProvider);
                        ref.invalidate(studentStatsProvider);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                                content: Text(
                                    '${s.firstName} ${s.lastName} restored to active')),
                          );
                        }
                      },
                      onView: () => context.go('/students/${s.id}'),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final int count;
  const _Header({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Archived Students',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            '$count student${count != 1 ? 's' : ''} with inactive, graduated, or dropped status',
            style: const TextStyle(color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _ArchiveCard extends StatelessWidget {
  final StudentsTableData student;
  final VoidCallback onRestore;
  final VoidCallback onView;

  const _ArchiveCard({
    required this.student,
    required this.onRestore,
    required this.onView,
  });

  Color _statusColor(String s) {
    switch (s) {
      case 'graduated':
        return AppTheme.success;
      case 'inactive':
        return AppTheme.warning;
      case 'dropped':
        return AppTheme.danger;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = _statusColor(student.status);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.15),
          child: Text(
            student.firstName[0] + student.lastName[0],
            style: TextStyle(
                color: color, fontWeight: FontWeight.w700, fontSize: 14),
          ),
        ),
        title: Text(
          '${student.lastName}, ${student.firstName}${student.middleName != null ? ' ${student.middleName![0]}.' : ''}',
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${student.studentId} • ${student.college} — ${student.course}',
          style: const TextStyle(fontSize: 12),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                student.status[0].toUpperCase() + student.status.substring(1),
                style: TextStyle(
                    fontSize: 11,
                    color: color,
                    fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(width: 8),
            OutlinedButton(
              onPressed: onView,
              style: OutlinedButton.styleFrom(
                  visualDensity: VisualDensity.compact),
              child: const Text('View'),
            ),
            const SizedBox(width: 6),
            ElevatedButton(
              onPressed: onRestore,
              style: ElevatedButton.styleFrom(
                  visualDensity: VisualDensity.compact),
              child: const Text('Restore'),
            ),
          ],
        ),
      ),
    );
  }
}
