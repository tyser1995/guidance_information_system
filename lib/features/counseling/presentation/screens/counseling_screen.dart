import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/paginated_table.dart';
import '../../../../core/widgets/filter_bar.dart';
import '../providers/counseling_provider.dart';
import '../../domain/entities/counseling_session_entity.dart';

class CounselingScreen extends ConsumerWidget {
  const CounselingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(counselingFilterProvider);
    final notifier = ref.read(counselingFilterProvider.notifier);
    final listAsync = ref.watch(counselingListProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: const Text('Counseling Sessions'),
        actions: [
          FilledButton.icon(
            onPressed: () => context.go('/counseling/new'),
            icon: const Icon(Icons.add, size: 18),
            label: const Text('New Session'),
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
                  ('scheduled', 'Scheduled'),
                  ('completed', 'Completed'),
                  ('cancelled', 'Cancelled'),
                  ('follow_up', 'Follow-up'),
                ],
                onChanged: (v) => notifier.setStatus(v ?? ''),
              ),
              FilterDropdown(
                label: 'Type',
                value: filter.sessionType,
                items: const [
                  ('individual', 'Individual'),
                  ('group', 'Group'),
                  ('crisis', 'Crisis'),
                  ('academic', 'Academic'),
                  ('career', 'Career'),
                  ('personal', 'Personal'),
                ],
                onChanged: (v) => notifier.setType(v ?? ''),
              ),
            ],
          ),
          Expanded(
            child: listAsync.when(
              loading: () =>
                  const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('Error: $e')),
              data: (data) {
                final (sessions, total) = data;
                return GisPaginatedTable<CounselingSessionEntity>(
                  rows: sessions,
                  totalCount: total,
                  currentPage: filter.page,
                  pageSize: 15,
                  onPageChanged: notifier.setPage,
                  columns: const [
                    DataColumn(label: Text('Student ID')),
                    DataColumn(label: Text('Date')),
                    DataColumn(label: Text('Type')),
                    DataColumn(label: Text('Concern')),
                    DataColumn(label: Text('Status')),
                    DataColumn(label: Text('Follow-up')),
                    DataColumn(label: Text('Session #')),
                    DataColumn(label: Text('Actions')),
                  ],
                  rowBuilder: (s) => DataRow(cells: [
                    DataCell(Text(s.studentId,
                        style: const TextStyle(fontSize: 12))),
                    DataCell(Text(s.sessionDate)),
                    DataCell(Text(s.sessionType)),
                    DataCell(SizedBox(
                      width: 180,
                      child: Text(s.concern,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                    )),
                    DataCell(_StatusChip(s.status)),
                    DataCell(s.requiresFollowUp
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.event, size: 14,
                                  color: Colors.orange),
                              const SizedBox(width: 4),
                              Text(s.followUpDate ?? '—',
                                  style:
                                      const TextStyle(fontSize: 12)),
                            ],
                          )
                        : const Text('—')),
                    DataCell(Text('#${s.sessionNumber}')),
                    DataCell(Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, size: 18),
                          onPressed: () =>
                              context.go('/counseling/${s.id}/edit'),
                          tooltip: 'Edit',
                        ),
                        _DeleteSessionButton(sessionId: s.id),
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
      'scheduled' => Colors.blue,
      'completed' => Colors.green,
      'cancelled' => Colors.red,
      'follow_up' => Colors.orange,
      _ => Colors.grey,
    };
    final label = status.replaceAll('_', ' ');
    return Chip(
      label: Text(label[0].toUpperCase() + label.substring(1),
          style: TextStyle(fontSize: 11, color: color)),
      backgroundColor: color.withOpacity(0.1),
      side: BorderSide(color: color.withOpacity(0.3)),
      visualDensity: VisualDensity.compact,
      padding: EdgeInsets.zero,
    );
  }
}

class _DeleteSessionButton extends ConsumerWidget {
  final String sessionId;
  const _DeleteSessionButton({required this.sessionId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return IconButton(
      icon: const Icon(Icons.delete_outline, size: 18, color: Colors.red),
      onPressed: () async {
        final ok = await showDialog<bool>(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Delete Session?'),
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
          await ref.read(counselingFormProvider.notifier).delete(sessionId);
        }
      },
    );
  }
}
