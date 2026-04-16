import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/paginated_table.dart';
import '../../../../core/widgets/filter_bar.dart';
import '../../../../core/utils/date_formatter.dart';
import '../providers/students_provider.dart';
import '../../domain/entities/student_entity.dart';

class StudentsScreen extends ConsumerWidget {
  const StudentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(studentsFilterProvider);
    final notifier = ref.read(studentsFilterProvider.notifier);
    final listAsync = ref.watch(studentsListProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: const Text('Students'),
        actions: [
          FilledButton.icon(
            onPressed: () => context.go('/students/new'),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Student'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primaryColor,
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          FilterBar(
            onReset: notifier.reset,
            filters: [
              SearchField(
                initialValue: filter.search,
                onSearch: notifier.setSearch,
                hintText: 'Search name, ID, course...',
                width: 260,
              ),
              FilterDropdown(
                label: 'College',
                value: filter.college,
                items: const [
                  ('CCS', 'CCS'),
                  ('CAS', 'CAS'),
                  ('CBA', 'CBA'),
                  ('COE', 'COE'),
                  ('CN', 'CN'),
                  ('COM', 'COM'),
                  ('ETHRM', 'ETHRM'),
                ],
                onChanged: (v) => notifier.setCollege(v ?? ''),
              ),
              FilterDropdown(
                label: 'Type',
                value: filter.studentType,
                items: StudentType.all
                    .map((t) => (t, StudentType.label(t)))
                    .toList(),
                onChanged: (v) => notifier.setType(v ?? ''),
              ),
              FilterDropdown(
                label: 'Status',
                value: filter.status,
                items: const [
                  ('active', 'Active'),
                  ('inactive', 'Inactive'),
                  ('graduated', 'Graduated'),
                  ('dropped', 'Dropped'),
                ],
                onChanged: (v) => notifier.setStatus(v ?? ''),
              ),
              FilterDropdown(
                label: 'Cumulative',
                value: filter.hasCumulativeRecord == null
                    ? ''
                    : filter.hasCumulativeRecord!
                        ? 'yes'
                        : 'no',
                items: const [('yes', 'Submitted'), ('no', 'Missing')],
                onChanged: (v) => notifier.setCumulative(
                    v == null || v.isEmpty ? null : v == 'yes'),
              ),
              FilterDropdown(
                label: 'Psych Test',
                value: filter.hasPsychTest == null
                    ? ''
                    : filter.hasPsychTest!
                        ? 'yes'
                        : 'no',
                items: const [('yes', 'Completed'), ('no', 'Missing')],
                onChanged: (v) => notifier.setPsych(
                    v == null || v.isEmpty ? null : v == 'yes'),
              ),
            ],
          ),
          Expanded(
            child: listAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (data) {
                final (students, total) = data;
                return GisPaginatedTable<StudentEntity>(
                  rows: students,
                  totalCount: total,
                  currentPage: filter.page,
                  pageSize: 15,
                  isLoading: listAsync.isLoading,
                  onPageChanged: notifier.setPage,
                  columns: const [
                    DataColumn(label: Text('Student ID')),
                    DataColumn(label: Text('Name')),
                    DataColumn(label: Text('College')),
                    DataColumn(label: Text('Course')),
                    DataColumn(label: Text('Year')),
                    DataColumn(label: Text('Type')),
                    DataColumn(label: Text('Cumulative')),
                    DataColumn(label: Text('Psych')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rowBuilder: (student) => DataRow(cells: [
                    DataCell(Text(student.studentId,
                        style: const TextStyle(
                            fontFamily: 'monospace', fontSize: 12))),
                    DataCell(
                      InkWell(
                        onTap: () => context.go('/students/${student.id}'),
                        child: Text(
                          student.displayName,
                          style: const TextStyle(
                              color: AppTheme.primaryColor,
                              fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                    DataCell(Text(student.college)),
                    DataCell(Text(student.course)),
                    DataCell(Text(student.yearLevel)),
                    DataCell(
                      _TypeChip(type: student.studentType),
                    ),
                    DataCell(
                      _StatusDot(value: student.hasCumulativeRecord),
                    ),
                    DataCell(
                      _StatusDot(value: student.hasPsychTest),
                    ),
                    DataCell(
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.visibility, size: 18),
                            onPressed: () =>
                                context.go('/students/${student.id}'),
                            tooltip: 'View',
                          ),
                          IconButton(
                            icon: const Icon(Icons.edit, size: 18),
                            onPressed: () =>
                                context.go('/students/${student.id}/edit'),
                            tooltip: 'Edit',
                          ),
                          _DeleteButton(student: student),
                        ],
                      ),
                    ),
                  ]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _TypeChip extends StatelessWidget {
  final String type;
  const _TypeChip({required this.type});

  @override
  Widget build(BuildContext context) {
    final color = switch (type) {
      'freshman' => Colors.blue,
      'transferee' => Colors.purple,
      'shiftee' => Colors.orange,
      _ => Colors.teal,
    };
    return Chip(
      label: Text(StudentType.label(type),
          style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.3)),
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
    );
  }
}

class _StatusDot extends StatelessWidget {
  final bool value;
  const _StatusDot({required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          value ? Icons.check_circle : Icons.cancel,
          size: 16,
          color: value ? Colors.green : Colors.red[300],
        ),
        const SizedBox(width: 4),
        Text(
          value ? 'Yes' : 'No',
          style: TextStyle(
              fontSize: 12, color: value ? Colors.green : Colors.red[300]),
        ),
      ],
    );
  }
}

class _DeleteButton extends ConsumerWidget {
  final StudentEntity student;
  const _DeleteButton({required this.student});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
      tooltip: 'Delete',
      onPressed: () async {
        final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Confirm Delete'),
            content:
                Text('Delete ${student.displayName}? This cannot be undone.'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel')),
              FilledButton(
                  onPressed: () => Navigator.pop(context, true),
                  style: FilledButton.styleFrom(
                      backgroundColor: Colors.red),
                  child: const Text('Delete')),
            ],
          ),
        );
        if (ok == true) {
          await ref.read(studentFormProvider.notifier).delete(student.id);
        }
      },
    );
  }
}
