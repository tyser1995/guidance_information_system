import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../database/app_database.dart';
import '../../../../injection_container.dart';

// ─── Providers ───────────────────────────────────────────────────────────────

final _inactiveStudentsProvider =
    FutureProvider<List<StudentsTableData>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.studentsTable)
        ..where((t) => t.status.equals('inactive'))
        ..orderBy([(t) => OrderingTerm.asc(t.lastName)]))
      .get();
});

final _shifteeStudentsProvider =
    FutureProvider<List<StudentsTableData>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.studentsTable)
        ..where((t) => t.studentType.equals('shiftee'))
        ..orderBy([(t) => OrderingTerm.asc(t.lastName)]))
      .get();
});

final _missingCumulativeProvider =
    FutureProvider<List<StudentsTableData>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.studentsTable)
        ..where((t) =>
            t.hasCumulativeRecord.equals(false) & t.status.equals('active'))
        ..orderBy([(t) => OrderingTerm.asc(t.lastName)]))
      .get();
});

final _missingPsychProvider =
    FutureProvider<List<StudentsTableData>>((ref) async {
  final db = ref.watch(databaseProvider);
  return (db.select(db.studentsTable)
        ..where(
            (t) => t.hasPsychTest.equals(false) & t.status.equals('active'))
        ..orderBy([(t) => OrderingTerm.asc(t.lastName)]))
      .get();
});

// ─── Screen ──────────────────────────────────────────────────────────────────

class MonitoringScreen extends ConsumerStatefulWidget {
  const MonitoringScreen({super.key});

  @override
  ConsumerState<MonitoringScreen> createState() => _MonitoringScreenState();
}

class _MonitoringScreenState extends ConsumerState<MonitoringScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      body: Column(
        children: [
          _MonitoringHeader(tabs: _tabs),
          Expanded(
            child: TabBarView(
              controller: _tabs,
              children: [
                _StudentList(
                  provider: _inactiveStudentsProvider,
                  emptyMessage: 'No inactive students',
                  emptyIcon: Icons.person_off_outlined,
                ),
                _StudentList(
                  provider: _shifteeStudentsProvider,
                  emptyMessage: 'No shiftees found',
                  emptyIcon: Icons.swap_horiz_rounded,
                ),
                _StudentList(
                  provider: _missingCumulativeProvider,
                  emptyMessage: 'All active students have cumulative records',
                  emptyIcon: Icons.assignment_turned_in_outlined,
                ),
                _StudentList(
                  provider: _missingPsychProvider,
                  emptyMessage: 'All active students have psych tests',
                  emptyIcon: Icons.psychology_outlined,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MonitoringHeader extends ConsumerWidget {
  final TabController tabs;
  const _MonitoringHeader({required this.tabs});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final inactive = ref.watch(_inactiveStudentsProvider);
    final shiftees = ref.watch(_shifteeStudentsProvider);
    final noCumulative = ref.watch(_missingCumulativeProvider);
    final noPsych = ref.watch(_missingPsychProvider);

    int _count(AsyncValue<List<StudentsTableData>> v) =>
        v.valueOrNull?.length ?? 0;

    return Container(
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
            child: Text(
              'Status Monitoring',
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          TabBar(
            controller: tabs,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              _CountTab('Inactive', _count(inactive), AppTheme.warning),
              _CountTab('Shiftees', _count(shiftees), AppTheme.info),
              _CountTab(
                  'No Cumulative', _count(noCumulative), AppTheme.danger),
              _CountTab('No Psych Test', _count(noPsych), AppTheme.primary),
            ],
          ),
        ],
      ),
    );
  }
}

class _CountTab extends StatelessWidget {
  final String label;
  final int count;
  final Color color;
  const _CountTab(this.label, this.count, this.color);

  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: color),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentList extends ConsumerWidget {
  final ProviderBase<AsyncValue<List<StudentsTableData>>> provider;
  final String emptyMessage;
  final IconData emptyIcon;

  const _StudentList({
    required this.provider,
    required this.emptyMessage,
    required this.emptyIcon,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncData = ref.watch(provider);

    return asyncData.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (students) {
        if (students.isEmpty) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(emptyIcon, size: 56, color: Colors.grey[300]),
                const SizedBox(height: 12),
                Text(emptyMessage,
                    style: const TextStyle(color: AppTheme.textSecondary)),
              ],
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: students.length,
          itemBuilder: (context, i) {
            final s = students[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor:
                      AppTheme.primary.withValues(alpha: 0.1),
                  child: Text(
                    s.firstName[0] + s.lastName[0],
                    style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: AppTheme.primary),
                  ),
                ),
                title: Text(
                  '${s.lastName}, ${s.firstName}',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${s.studentId} • ${s.college} — ${s.yearLevel}',
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: TextButton(
                  onPressed: () => context.go('/students/${s.id}'),
                  child: const Text('View'),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
