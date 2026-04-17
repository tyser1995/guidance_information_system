import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/constants/app_constants.dart';
import '../providers/students_provider.dart';
import '../providers/medical_history_provider.dart';
import '../../../psychological/presentation/providers/psych_provider.dart';
import '../../../counseling/presentation/providers/counseling_provider.dart';

class StudentDetailScreen extends ConsumerWidget {
  final String id;
  const StudentDetailScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final studentAsync = ref.watch(studentDetailProvider(id));
    final psychAsync = ref.watch(psychByStudentProvider(id));
    final counselingAsync = ref.watch(counselingByStudentProvider(id));
    final medicalAsync = ref.watch(medicalHistoryProvider(id));

    return studentAsync.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, _) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (student) {
        if (student == null) {
          return const Scaffold(body: Center(child: Text('Student not found')));
        }
        return Scaffold(
          backgroundColor: AppTheme.surfaceColor,
          appBar: AppBar(
            title: Text(student.displayName),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.go('/students'),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => context.go('/students/$id/edit'),
                tooltip: 'Edit',
              ),
              const SizedBox(width: 8),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left column
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      // Profile card
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 32,
                                    backgroundColor:
                                        AppTheme.primaryColor.withOpacity(0.1),
                                    child: Text(
                                      student.firstName[0] +
                                          student.lastName[0],
                                      style: const TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                        color: AppTheme.primaryColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          student.fullName,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleLarge
                                              ?.copyWith(
                                                  fontWeight: FontWeight.w800),
                                        ),
                                        Text(
                                          student.studentId,
                                          style: const TextStyle(
                                              fontFamily: 'monospace',
                                              color: AppTheme.primaryColor),
                                        ),
                                        Text('${student.college} — ${student.course}',
                                            style: const TextStyle(
                                                color: Colors.grey)),
                                      ],
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      _StatusBadge(student.hasCumulativeRecord,
                                          'Cumulative'),
                                      const SizedBox(width: 8),
                                      _StatusBadge(
                                          student.hasPsychTest, 'Psych Test'),
                                    ],
                                  ),
                                ],
                              ),
                              const Divider(height: 32),
                              _InfoGrid([
                                ('Gender', student.gender),
                                ('Year Level', student.yearLevel),
                                ('Type', StudentType.label(student.studentType)),
                                ('Status', student.status.toUpperCase()),
                                ('Birth Date',
                                    DateFormatter.formatDate(student.birthDate)),
                                ('Birth Place', student.birthPlace ?? '—'),
                                ('Phone', student.phone ?? '—'),
                                ('Email', student.email ?? '—'),
                                ('Religion', student.religion ?? '—'),
                                ('Nationality', student.nationality),
                                ('Address', student.address ?? '—'),
                                ('Enrolled',
                                    DateFormatter.formatDate(student.enrolledAt)),
                              ]),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Medical history
                      medicalAsync.when(
                        loading: () => const SizedBox.shrink(),
                        error: (_, __) => const SizedBox.shrink(),
                        data: (medical) {
                          if (medical == null || medical.isEmpty) {
                            return const SizedBox.shrink();
                          }
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _CardTitle('Medical History'),
                                  _InfoGrid([
                                    if (medical.illnesses?.isNotEmpty ?? false)
                                      ('Illnesses', medical.illnesses!),
                                    if (medical.medications?.isNotEmpty ?? false)
                                      ('Medications', medical.medications!),
                                    if (medical.allergies?.isNotEmpty ?? false)
                                      ('Allergies', medical.allergies!),
                                    if (medical.conditions?.isNotEmpty ?? false)
                                      ('Other Conditions', medical.conditions!),
                                  ]),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      // Family
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CardTitle("Family Background"),
                              _InfoGrid([
                                ("Father", student.fatherName ?? '—'),
                                ("Father's Occupation",
                                    student.fatherOccupation ?? '—'),
                                ("Mother", student.motherName ?? '—'),
                                ("Mother's Occupation",
                                    student.motherOccupation ?? '—'),
                                ("Parent Address",
                                    student.parentAddress ?? '—'),
                                ("Parent Phone", student.parentPhone ?? '—'),
                              ]),
                              if (student.emergencyContact != null) ...[
                                const Divider(height: 24),
                                _CardTitle('Emergency Contact'),
                                _InfoGrid([
                                  ('Name', student.emergencyContact ?? '—'),
                                  ('Relation',
                                      student.emergencyRelation ?? '—'),
                                  ('Phone', student.emergencyPhone ?? '—'),
                                ]),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                // Right column
                Expanded(
                  child: Column(
                    children: [
                      // Quick actions
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _CardTitle('Quick Actions'),
                              FilledButton.icon(
                                onPressed: () => context.go(
                                    '/psychological/new?studentId=$id'),
                                icon: const Icon(Icons.psychology, size: 16),
                                label: const Text('Add Psych Test'),
                              ),
                              const SizedBox(height: 8),
                              FilledButton.icon(
                                onPressed: () => context
                                    .go('/counseling/new?studentId=$id'),
                                icon: const Icon(Icons.forum, size: 16),
                                label: const Text('Schedule Counseling'),
                                style: FilledButton.styleFrom(
                                    backgroundColor: AppTheme.secondaryColor),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Psych tests
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CardTitle('Psychological Tests'),
                              psychAsync.when(
                                loading: () =>
                                    const CircularProgressIndicator(),
                                error: (e, _) => Text('Error: $e'),
                                data: (tests) {
                                  if (tests.isEmpty) {
                                    return const Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Text('No tests on record',
                                          style:
                                              TextStyle(color: Colors.grey)),
                                    );
                                  }
                                  return ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: tests.length,
                                    separatorBuilder: (_, __) =>
                                        const Divider(),
                                    itemBuilder: (_, i) {
                                      final t = tests[i];
                                      return ListTile(
                                        dense: true,
                                        contentPadding: EdgeInsets.zero,
                                        title: Text(t.testType,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600)),
                                        subtitle: Text(
                                            '${t.schoolYear} • ${t.semester}'),
                                        trailing: t.casScale != null
                                            ? Chip(
                                                label: Text(
                                                    CasScale.label(t.casScale!),
                                                    style: const TextStyle(
                                                        fontSize: 11)),
                                                visualDensity:
                                                    VisualDensity.compact,
                                              )
                                            : null,
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Counseling sessions
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _CardTitle('Counseling Sessions'),
                              counselingAsync.when(
                                loading: () =>
                                    const CircularProgressIndicator(),
                                error: (e, _) => Text('Error: $e'),
                                data: (sessions) {
                                  if (sessions.isEmpty) {
                                    return const Padding(
                                      padding: EdgeInsets.all(16),
                                      child: Text('No sessions on record',
                                          style:
                                              TextStyle(color: Colors.grey)),
                                    );
                                  }
                                  return ListView.separated(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: sessions.length,
                                    separatorBuilder: (_, __) =>
                                        const Divider(),
                                    itemBuilder: (_, i) {
                                      final s = sessions[i];
                                      return ListTile(
                                        dense: true,
                                        contentPadding: EdgeInsets.zero,
                                        title: Text(s.concern,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600)),
                                        subtitle: Text(s.sessionDate),
                                        trailing: Chip(
                                          label: Text(s.status,
                                              style: const TextStyle(
                                                  fontSize: 11)),
                                          visualDensity:
                                              VisualDensity.compact,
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
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final bool value;
  final String label;
  const _StatusBadge(this.value, this.label);

  @override
  Widget build(BuildContext context) {
    final color = value ? Colors.green : Colors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(value ? Icons.check : Icons.close, size: 12, color: color),
          const SizedBox(width: 4),
          Text(label, style: TextStyle(fontSize: 11, color: color)),
        ],
      ),
    );
  }
}

class _InfoGrid extends StatelessWidget {
  final List<(String, String)> items;
  const _InfoGrid(this.items);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 24,
      runSpacing: 12,
      children: items
          .map((item) => SizedBox(
                width: 200,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.$1,
                        style: TextStyle(
                            fontSize: 11, color: Colors.grey[600])),
                    Text(item.$2.isEmpty ? '—' : item.$2,
                        style: const TextStyle(
                            fontWeight: FontWeight.w500)),
                  ],
                ),
              ))
          .toList(),
    );
  }
}

class _CardTitle extends StatelessWidget {
  final String text;
  const _CardTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.primaryColor,
            ),
      ),
    );
  }
}
