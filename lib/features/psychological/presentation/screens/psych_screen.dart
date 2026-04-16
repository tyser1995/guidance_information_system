import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/paginated_table.dart';
import '../../../../core/widgets/filter_bar.dart';
import '../providers/psych_provider.dart';
import '../../domain/entities/psych_test_entity.dart';

class PsychScreen extends ConsumerWidget {
  const PsychScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(psychFilterProvider);
    final notifier = ref.read(psychFilterProvider.notifier);
    final listAsync = ref.watch(psychListProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: const Text('Psychological Tests'),
        actions: [
          FilledButton.icon(
            onPressed: () => context.go('/psychological/new'),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('Add Test'),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppTheme.primaryColor,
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
              FilterDropdown(
                label: 'Status',
                value: filter.status,
                items: const [
                  ('pending', 'Pending'),
                  ('completed', 'Completed'),
                  ('interpreted', 'Interpreted'),
                ],
                onChanged: (v) => notifier.setStatus(v ?? ''),
              ),
              FilterDropdown(
                label: 'CAS Scale',
                value: filter.casScale,
                items: [
                  'normal', 'mild', 'moderate', 'severe', 'very_severe'
                ].map((s) => (s, CasScale.label(s))).toList(),
                onChanged: (v) => notifier.setCasScale(v ?? ''),
              ),
              FilterDropdown(
                label: 'Needs Counseling',
                value: filter.needsCounseling == null
                    ? ''
                    : filter.needsCounseling!
                        ? 'yes'
                        : 'no',
                items: const [('yes', 'Yes'), ('no', 'No')],
                onChanged: (v) => notifier.setNeedsCounseling(
                    v == null || v.isEmpty ? null : v == 'yes'),
              ),
            ],
          ),
          Expanded(
            child: listAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (data) {
                final (tests, total) = data;
                return GisPaginatedTable<PsychTestEntity>(
                  rows: tests,
                  totalCount: total,
                  currentPage: filter.page,
                  pageSize: 15,
                  onPageChanged: notifier.setPage,
                  columns: const [
                    DataColumn(label: Text('Student ID')),
                    DataColumn(label: Text('Test Type')),
                    DataColumn(label: Text('School Year')),
                    DataColumn(label: Text('Semester')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('CAS Scale')),
                    DataColumn(label: Text('Counseling')),
                    DataColumn(label: Text('Test Date')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rowBuilder: (test) => DataRow(cells: [
                    DataCell(Text(test.studentId,
                        style: const TextStyle(fontSize: 12))),
                    DataCell(Text(test.testType)),
                    DataCell(Text(test.schoolYear)),
                    DataCell(Text(test.semester)),
                    DataCell(_StatusChip(test.status)),
                    DataCell(test.casScale != null
                        ? _CasChip(test.casScale!)
                        : const Text('—')),
                    DataCell(test.needsCounseling
                        ? const Icon(Icons.flag, color: Colors.red, size: 16)
                        : const SizedBox.shrink()),
                    DataCell(Text(
                        DateFormatter.formatDate(test.testDate),
                        style: const TextStyle(fontSize: 12))),
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, size: 18),
                          onPressed: () =>
                              context.go('/psychological/${test.id}/edit'),
                          tooltip: 'Edit',
                        ),
                        _DeleteTestButton(testId: test.id),
                      ],
                    )),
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

class _StatusChip extends StatelessWidget {
  final String status;
  const _StatusChip(this.status);

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'pending' => Colors.orange,
      'completed' => Colors.blue,
      'interpreted' => Colors.green,
      _ => Colors.grey,
    };
    return Chip(
      label: Text(status[0].toUpperCase() + status.substring(1),
          style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.3)),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );
  }
}

class _CasChip extends StatelessWidget {
  final String scale;
  const _CasChip(this.scale);

  static const _colors = {
    'normal': Color(0xFF4CAF50),
    'mild': Color(0xFF8BC34A),
    'moderate': Color(0xFFFFC107),
    'severe': Color(0xFFFF9800),
    'very_severe': Color(0xFFF44336),
  };

  @override
  Widget build(BuildContext context) {
    final color = _colors[scale] ?? Colors.grey;
    return Chip(
      label: Text(CasScale.label(scale),
          style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.3)),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );
  }
}

class _DeleteTestButton extends ConsumerWidget {
  final String testId;
  const _DeleteTestButton({required this.testId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
      onPressed: () async {
        final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Delete Test?'),
            content: const Text('This action cannot be undone.'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: const Text('Cancel')),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Delete'),
              ),
            ],
          ),
        );
        if (ok == true) {
          await ref.read(psychFormProvider.notifier).delete(testId);
        }
      },
    );
  }
}
