import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:fl_chart/fl_chart.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../students/presentation/providers/students_provider.dart';
import '../../../psychological/presentation/providers/psych_provider.dart';
import '../../../counseling/presentation/providers/counseling_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(currentUserProvider);
    final statsAsync = ref.watch(studentStatsProvider);
    final casAsync = ref.watch(casDistributionProvider);
    final followUpsAsync = ref.watch(upcomingFollowUpsProvider);

    return Scaffold(
      backgroundColor: AppTheme.surface,
      appBar: AppBar(
        title: const Text('Dashboard'),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                'Welcome, ${user?.fullName ?? ''}',
                style: const TextStyle(
                    fontSize: 13, color: AppTheme.textSecondary),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats row
            statsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
              data: (stats) => GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.2,
                children: [
                  StatCard(
                    label: 'Total Students',
                    value: '${stats['total'] ?? 0}',
                    icon: Icons.people,
                    color: AppTheme.primaryColor,
                    onTap: () => context.go('/students'),
                  ),
                  StatCard(
                    label: 'Missing Cumulative Records',
                    value: '${stats['noCumulative'] ?? 0}',
                    icon: Icons.description_outlined,
                    color: AppTheme.accentColor,
                    onTap: () => context.go('/students'),
                  ),
                  StatCard(
                    label: 'Missing Psych Test',
                    value: '${stats['noPsych'] ?? 0}',
                    icon: Icons.psychology_outlined,
                    color: AppTheme.errorColor,
                    onTap: () => context.go('/psychological'),
                  ),
                  followUpsAsync.when(
                    loading: () => const StatCard(
                      label: 'Upcoming Follow-ups',
                      value: '...',
                      icon: Icons.event_note,
                      color: AppTheme.secondaryColor,
                    ),
                    error: (_, __) => const StatCard(
                      label: 'Upcoming Follow-ups',
                      value: '—',
                      icon: Icons.event_note,
                      color: AppTheme.secondaryColor,
                    ),
                    data: (items) => StatCard(
                      label: 'Upcoming Follow-ups',
                      value: '${items.length}',
                      icon: Icons.event_note,
                      color: AppTheme.secondaryColor,
                      onTap: () => context.go('/counseling'),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Charts row
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // CAS Distribution chart
                Expanded(
                  flex: 2,
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'CAS Scale Distribution',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 200,
                            child: casAsync.when(
                              loading: () => const Center(
                                  child: CircularProgressIndicator()),
                              error: (e, _) => Text('Error: $e'),
                              data: (data) {
                                if (data.isEmpty) {
                                  return const Center(
                                      child: Text('No data yet'));
                                }
                                return _CasChart(data: data);
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Upcoming follow-ups
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Upcoming Follow-ups',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 12),
                          followUpsAsync.when(
                            loading: () => const CircularProgressIndicator(),
                            error: (e, _) => Text('Error: $e'),
                            data: (items) {
                              if (items.isEmpty) {
                                return const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 20),
                                  child: Center(
                                    child: Text('No upcoming follow-ups',
                                        style:
                                            TextStyle(color: Colors.grey)),
                                  ),
                                );
                              }
                              return ListView.separated(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: items.take(5).length,
                                separatorBuilder: (_, __) => const Divider(),
                                itemBuilder: (_, i) {
                                  final session = items[i];
                                  return ListTile(
                                    dense: true,
                                    contentPadding: EdgeInsets.zero,
                                    leading: Container(
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondaryColor
                                            .withOpacity(0.1),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(Icons.event,
                                          color: AppTheme.secondaryColor,
                                          size: 16),
                                    ),
                                    title: Text(
                                      session.followUpDate ?? '—',
                                      style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    subtitle: Text(
                                      session.concern,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style:
                                          const TextStyle(fontSize: 12),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CasChart extends StatelessWidget {
  final Map<String, int> data;
  const _CasChart({required this.data});

  static const _colors = {
    'normal': Color(0xFF4CAF50),
    'mild': Color(0xFF8BC34A),
    'moderate': Color(0xFFFFC107),
    'severe': Color(0xFFFF9800),
    'very_severe': Color(0xFFF44336),
  };

  @override
  Widget build(BuildContext context) {
    final sections = data.entries
        .where((e) => e.value > 0)
        .map((e) => PieChartSectionData(
              value: e.value.toDouble(),
              title: '${e.value}',
              color: _colors[e.key] ?? Colors.grey,
              radius: 70,
              titleStyle: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ))
        .toList();

    return Row(
      children: [
        Expanded(
          flex: 2,
          child: PieChart(PieChartData(
            sections: sections,
            sectionsSpace: 2,
            centerSpaceRadius: 30,
          )),
        ),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: data.entries
                .map((e) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Row(
                        children: [
                          Container(
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              color: _colors[e.key] ?? Colors.grey,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            CasScale.label(e.key),
                            style: const TextStyle(fontSize: 11),
                          ),
                        ],
                      ),
                    ))
                .toList(),
          ),
        ),
      ],
    );
  }
}
