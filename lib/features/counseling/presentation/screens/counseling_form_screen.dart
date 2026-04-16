import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../database/app_database.dart';
import '../../../../injection_container.dart';
import '../providers/counseling_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

class CounselingFormScreen extends ConsumerStatefulWidget {
  final String? sessionId;
  final String? studentId;
  const CounselingFormScreen({super.key, this.sessionId, this.studentId});

  bool get isEdit => sessionId != null;

  @override
  ConsumerState<CounselingFormScreen> createState() =>
      _CounselingFormScreenState();
}

class _CounselingFormScreenState
    extends ConsumerState<CounselingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentIdCtrl = TextEditingController();
  final _concernCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _interventionsCtrl = TextEditingController();
  final _recommendationsCtrl = TextEditingController();

  String _sessionType = 'individual';
  String _status = 'scheduled';
  String _sessionDate = '';
  String _followUpDate = '';
  bool _requiresFollowUp = false;
  int _sessionNumber = 1;

  @override
  void initState() {
    super.initState();
    if (widget.studentId != null) {
      _studentIdCtrl.text = widget.studentId!;
    }
    final now = DateTime.now();
    _sessionDate =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';

    if (widget.isEdit) _loadSession();
  }

  Future<void> _loadSession() async {
    final session = await ref
        .read(counselingDataSourceProvider)
        .getSessionById(widget.sessionId!);
    if (session == null) return;
    setState(() {
      _studentIdCtrl.text = session.studentId;
      _concernCtrl.text = session.concern;
      _notesCtrl.text = session.notes ?? '';
      _interventionsCtrl.text = session.interventions ?? '';
      _recommendationsCtrl.text = session.recommendations ?? '';
      _sessionType = session.sessionType;
      _status = session.status;
      _sessionDate = session.sessionDate;
      _followUpDate = session.followUpDate ?? '';
      _requiresFollowUp = session.requiresFollowUp;
      _sessionNumber = session.sessionNumber;
    });
  }

  @override
  void dispose() {
    _studentIdCtrl.dispose();
    _concernCtrl.dispose();
    _notesCtrl.dispose();
    _interventionsCtrl.dispose();
    _recommendationsCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final user = ref.read(currentUserProvider);

    final companion = CounselingSessionsTableCompanion(
      studentId: Value(_studentIdCtrl.text.trim()),
      counselorId: Value(user?.id ?? ''),
      sessionType: Value(_sessionType),
      concern: Value(_concernCtrl.text.trim()),
      sessionDate: Value(_sessionDate),
      status: Value(_status),
      notes: Value(_notesCtrl.text.trim().isEmpty
          ? null
          : _notesCtrl.text.trim()),
      interventions: Value(_interventionsCtrl.text.trim().isEmpty
          ? null
          : _interventionsCtrl.text.trim()),
      recommendations: Value(_recommendationsCtrl.text.trim().isEmpty
          ? null
          : _recommendationsCtrl.text.trim()),
      requiresFollowUp: Value(_requiresFollowUp),
      followUpDate: Value(_requiresFollowUp && _followUpDate.isNotEmpty
          ? _followUpDate
          : null),
      sessionNumber: Value(_sessionNumber),
    );

    final ok = await ref
        .read(counselingFormProvider.notifier)
        .save(companion, id: widget.sessionId);

    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                widget.isEdit ? 'Session updated' : 'Session added')),
      );
      context.go('/counseling');
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(counselingFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Session' : 'New Counseling Session'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/counseling'),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: SizedBox(
            width: 700,
            child: Form(
              key: _formKey,
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _SectionTitle('Session Details'),
                      Row(children: [
                        Expanded(child: TextFormField(
                          controller: _studentIdCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Student ID *'),
                          validator: (v) =>
                              Validators.required(v, 'Student ID'),
                          readOnly: widget.studentId != null && !widget.isEdit,
                        )),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 200,
                          child: DropdownButtonFormField<String>(
                            value: _sessionType,
                            decoration: const InputDecoration(
                                labelText: 'Session Type'),
                            items: [
                              'individual', 'group', 'crisis',
                              'academic', 'career', 'personal'
                            ]
                                .map((s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(
                                        s[0].toUpperCase() +
                                            s.substring(1))))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _sessionType = v!),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 160,
                          child: DropdownButtonFormField<String>(
                            value: _status,
                            decoration:
                                const InputDecoration(labelText: 'Status'),
                            items: [
                              'scheduled', 'completed', 'cancelled', 'follow_up'
                            ]
                                .map((s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(s.replaceAll('_', ' ')[0]
                                            .toUpperCase() +
                                        s.replaceAll('_', ' ').substring(1))))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _status = v!),
                          ),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(
                          child: InkWell(
                            onTap: () async {
                              final d = await showDatePicker(
                                context: context,
                                initialDate: DateTime.tryParse(_sessionDate) ??
                                    DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate:
                                    DateTime.now().add(const Duration(days: 365)),
                              );
                              if (d != null) {
                                setState(() => _sessionDate =
                                    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}');
                              }
                            },
                            child: InputDecorator(
                              decoration:
                                  const InputDecoration(labelText: 'Session Date *'),
                              child: Text(_sessionDate.isEmpty
                                  ? 'Select date'
                                  : _sessionDate),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 120,
                          child: TextFormField(
                            initialValue: '$_sessionNumber',
                            decoration: const InputDecoration(
                                labelText: 'Session #'),
                            keyboardType: TextInputType.number,
                            onChanged: (v) =>
                                _sessionNumber = int.tryParse(v) ?? 1,
                          ),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _concernCtrl,
                        decoration: const InputDecoration(
                            labelText: 'Concern / Reason *'),
                        validator: (v) => Validators.required(v, 'Concern'),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _notesCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                            labelText: 'Session Notes',
                            alignLabelWithHint: true),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _interventionsCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                            labelText: 'Interventions Applied',
                            alignLabelWithHint: true),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _recommendationsCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                            labelText: 'Recommendations',
                            alignLabelWithHint: true),
                      ),
                      const SizedBox(height: 20),
                      _SectionTitle('Follow-up'),
                      CheckboxListTile(
                        title: const Text('Requires Follow-up'),
                        value: _requiresFollowUp,
                        onChanged: (v) =>
                            setState(() => _requiresFollowUp = v ?? false),
                        contentPadding: EdgeInsets.zero,
                      ),
                      if (_requiresFollowUp) ...[
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 200,
                          child: InkWell(
                            onTap: () async {
                              final d = await showDatePicker(
                                context: context,
                                initialDate:
                                    DateTime.tryParse(_followUpDate) ??
                                        DateTime.now()
                                            .add(const Duration(days: 7)),
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now()
                                    .add(const Duration(days: 365)),
                              );
                              if (d != null) {
                                setState(() => _followUpDate =
                                    '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}');
                              }
                            },
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                  labelText: 'Follow-up Date'),
                              child: Text(_followUpDate.isEmpty
                                  ? 'Select date'
                                  : _followUpDate),
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 24),
                      if (formState.error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(formState.error!,
                              style: const TextStyle(color: Colors.red)),
                        ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          OutlinedButton(
                            onPressed: () => context.go('/counseling'),
                            child: const Text('Cancel'),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: formState.isLoading ? null : _save,
                            icon: formState.isLoading
                                ? const SizedBox(
                                    width: 16,
                                    height: 16,
                                    child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 2))
                                : const Icon(Icons.save, size: 18),
                            label: Text(
                                widget.isEdit ? 'Update' : 'Save'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        text,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}
