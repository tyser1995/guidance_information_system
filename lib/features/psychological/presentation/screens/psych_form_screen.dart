import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../database/app_database.dart';
import '../../../../injection_container.dart';
import '../providers/psych_provider.dart';

class PsychFormScreen extends ConsumerStatefulWidget {
  final String? testId;
  final String? studentId;
  const PsychFormScreen({super.key, this.testId, this.studentId});

  bool get isEdit => testId != null;

  @override
  ConsumerState<PsychFormScreen> createState() => _PsychFormScreenState();
}

class _PsychFormScreenState extends ConsumerState<PsychFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _studentIdCtrl = TextEditingController();
  final _testTypeCtrl = TextEditingController(text: 'CAS-16PF');
  final _schoolYearCtrl = TextEditingController();
  final _remarksCtrl = TextEditingController();
  final _interpreterCtrl = TextEditingController();

  String _semester = '1st';
  String _status = 'pending';
  String? _casScale;
  bool _needsCounseling = false;
  DateTime? _testDate;

  // CAS scores
  double? _anxietyScore;
  double? _depressionScore;
  double? _stressScore;
  double? _selfEsteemScore;

  @override
  void initState() {
    super.initState();
    if (widget.studentId != null) _studentIdCtrl.text = widget.studentId!;
    final now = DateTime.now();
    _schoolYearCtrl.text =
        now.month >= 6 ? '${now.year}-${now.year + 1}' : '${now.year - 1}-${now.year}';
    if (widget.isEdit) _loadTest();
  }

  Future<void> _loadTest() async {
    final tests = await ref.read(psychDataSourceProvider).getTestById(widget.testId!);
    if (tests == null) return;
    setState(() {
      _studentIdCtrl.text = tests.studentId;
      _testTypeCtrl.text = tests.testType;
      _schoolYearCtrl.text = tests.schoolYear;
      _semester = tests.semester;
      _status = tests.status;
      _casScale = tests.casScale;
      _needsCounseling = tests.needsCounseling;
      _testDate = tests.testDate;
      _remarksCtrl.text = tests.remarks ?? '';
      _interpreterCtrl.text = tests.interpretedBy ?? '';
    });
  }

  @override
  void dispose() {
    _studentIdCtrl.dispose();
    _testTypeCtrl.dispose();
    _schoolYearCtrl.dispose();
    _remarksCtrl.dispose();
    _interpreterCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final companion = PsychologicalTestsTableCompanion(
      studentId: Value(_studentIdCtrl.text.trim()),
      testType: Value(_testTypeCtrl.text.trim()),
      schoolYear: Value(_schoolYearCtrl.text.trim()),
      semester: Value(_semester),
      status: Value(_status),
      casScale: Value(_casScale),
      needsCounseling: Value(_needsCounseling),
      testDate: Value(_testDate),
      interpretedBy: Value(_interpreterCtrl.text.trim().isEmpty
          ? null
          : _interpreterCtrl.text.trim()),
      remarks: Value(_remarksCtrl.text.trim().isEmpty
          ? null
          : _remarksCtrl.text.trim()),
    );

    final ok = await ref
        .read(psychFormProvider.notifier)
        .save(companion, id: widget.testId);

    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content:
                Text(widget.isEdit ? 'Test updated' : 'Test added')),
      );
      context.go('/psychological');
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(psychFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Test' : 'Add Psychological Test'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/psychological'),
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
                      _SectionTitle('Test Information'),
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
                        Expanded(child: TextFormField(
                          controller: _testTypeCtrl,
                          decoration:
                              const InputDecoration(labelText: 'Test Type *'),
                          validator: (v) =>
                              Validators.required(v, 'Test type'),
                        )),
                      ]),
                      const SizedBox(height: 16),
                      Row(children: [
                        Expanded(child: TextFormField(
                          controller: _schoolYearCtrl,
                          decoration: const InputDecoration(
                              labelText: 'School Year *'),
                          validator: (v) =>
                              Validators.required(v, 'School year'),
                        )),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 140,
                          child: DropdownButtonFormField<String>(
                            value: _semester,
                            decoration:
                                const InputDecoration(labelText: 'Semester'),
                            items: ['1st', '2nd', 'Summer']
                                .map((s) => DropdownMenuItem(
                                    value: s, child: Text(s)))
                                .toList(),
                            onChanged: (v) =>
                                setState(() => _semester = v!),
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
                              'pending', 'completed', 'interpreted'
                            ]
                                .map((s) => DropdownMenuItem(
                                    value: s,
                                    child: Text(s[0].toUpperCase() +
                                        s.substring(1))))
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
                                initialDate: _testDate ?? DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime.now(),
                              );
                              setState(() => _testDate = d);
                            },
                            child: InputDecorator(
                              decoration: const InputDecoration(
                                  labelText: 'Test Date'),
                              child: Text(
                                _testDate == null
                                    ? 'Select date'
                                    : '${_testDate!.year}-${_testDate!.month.toString().padLeft(2,'0')}-${_testDate!.day.toString().padLeft(2,'0')}',
                                style: TextStyle(
                                    color: _testDate == null
                                        ? Colors.grey
                                        : null),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: TextFormField(
                          controller: _interpreterCtrl,
                          decoration: const InputDecoration(
                              labelText: 'Interpreted By'),
                        )),
                      ]),
                      const SizedBox(height: 24),
                      _SectionTitle('CAS Scale Result'),
                      Row(children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            value: _casScale,
                            decoration: const InputDecoration(
                                labelText: 'Overall CAS Scale'),
                            items: [
                              const DropdownMenuItem(
                                  value: null, child: Text('Not set')),
                              ...['normal', 'mild', 'moderate', 'severe', 'very_severe']
                                  .map((s) => DropdownMenuItem(
                                      value: s,
                                      child: Text(CasScale.label(s)))),
                            ],
                            onChanged: (v) =>
                                setState(() => _casScale = v),
                          ),
                        ),
                        const SizedBox(width: 24),
                        Expanded(
                          child: CheckboxListTile(
                            title: const Text('Needs Counseling'),
                            subtitle: const Text(
                                'Flag student for immediate counseling'),
                            value: _needsCounseling,
                            onChanged: (v) =>
                                setState(() => _needsCounseling = v ?? false),
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ]),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _remarksCtrl,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Remarks / Interpretation Notes',
                          alignLabelWithHint: true,
                        ),
                      ),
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
                            onPressed: () => context.go('/psychological'),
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
                                        color: Colors.white, strokeWidth: 2))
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
