import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/validators.dart';
import '../../../../database/app_database.dart';
import '../providers/students_provider.dart';
import '../providers/medical_history_provider.dart';
import '../../../../injection_container.dart';

class StudentFormScreen extends ConsumerStatefulWidget {
  final String? studentId;
  const StudentFormScreen({super.key, this.studentId});

  bool get isEdit => studentId != null;

  @override
  ConsumerState<StudentFormScreen> createState() => _StudentFormScreenState();
}

class _StudentFormScreenState extends ConsumerState<StudentFormScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabs;
  final _formKey = GlobalKey<FormState>();
  bool _loaded = false;

  // Personal
  final _sidCtrl = TextEditingController();
  final _firstCtrl = TextEditingController();
  final _midCtrl = TextEditingController();
  final _lastCtrl = TextEditingController();
  final _suffixCtrl = TextEditingController();
  String _gender = 'Male';
  DateTime? _birthDate;
  final _birthPlaceCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _religionCtrl = TextEditingController();

  // Academic
  final _collegeCtrl = TextEditingController();
  final _courseCtrl = TextEditingController();
  String _yearLevel = '1st Year';
  String _studentType = 'freshman';
  String _status = 'active';

  // Family
  final _fatherCtrl = TextEditingController();
  final _fatherOccCtrl = TextEditingController();
  final _motherCtrl = TextEditingController();
  final _motherOccCtrl = TextEditingController();
  final _parentAddrCtrl = TextEditingController();
  final _parentPhoneCtrl = TextEditingController();

  // Emergency
  final _emergCtrl = TextEditingController();
  final _emergRelCtrl = TextEditingController();
  final _emergPhoneCtrl = TextEditingController();

  // Medical
  final _illnessesCtrl = TextEditingController();
  final _medicationsCtrl = TextEditingController();
  final _allergiesCtrl = TextEditingController();
  final _conditionsCtrl = TextEditingController();

  // Misc
  bool _hasCumulative = false;
  bool _hasPsych = false;
  final _remarksCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabs = TabController(length: 5, vsync: this);
    if (widget.isEdit) _loadStudent();
  }

  Future<void> _loadStudent() async {
    final data = await ref.read(studentDetailProvider(widget.studentId!).future);
    if (data == null) return;

    final medical = await ref.read(
        medicalHistoryProvider(widget.studentId!).future);
    if (medical != null) {
      _illnessesCtrl.text = medical.illnesses ?? '';
      _medicationsCtrl.text = medical.medications ?? '';
      _allergiesCtrl.text = medical.allergies ?? '';
      _conditionsCtrl.text = medical.conditions ?? '';
    }

    setState(() {
      _sidCtrl.text = data.studentId;
      _firstCtrl.text = data.firstName;
      _midCtrl.text = data.middleName ?? '';
      _lastCtrl.text = data.lastName;
      _suffixCtrl.text = data.suffix ?? '';
      _gender = data.gender;
      _birthDate = data.birthDate;
      _birthPlaceCtrl.text = data.birthPlace ?? '';
      _addressCtrl.text = data.address ?? '';
      _phoneCtrl.text = data.phone ?? '';
      _emailCtrl.text = data.email ?? '';
      _religionCtrl.text = data.religion ?? '';
      _collegeCtrl.text = data.college;
      _courseCtrl.text = data.course;
      _yearLevel = data.yearLevel;
      _studentType = data.studentType;
      _status = data.status;
      _fatherCtrl.text = data.fatherName ?? '';
      _fatherOccCtrl.text = data.fatherOccupation ?? '';
      _motherCtrl.text = data.motherName ?? '';
      _motherOccCtrl.text = data.motherOccupation ?? '';
      _parentAddrCtrl.text = data.parentAddress ?? '';
      _parentPhoneCtrl.text = data.parentPhone ?? '';
      _emergCtrl.text = data.emergencyContact ?? '';
      _emergRelCtrl.text = data.emergencyRelation ?? '';
      _emergPhoneCtrl.text = data.emergencyPhone ?? '';
      _hasCumulative = data.hasCumulativeRecord;
      _hasPsych = data.hasPsychTest;
      _remarksCtrl.text = data.remarks ?? '';
      _loaded = true;
    });
  }

  @override
  void dispose() {
    _tabs.dispose();
    for (final c in [
      _sidCtrl, _firstCtrl, _midCtrl, _lastCtrl, _suffixCtrl,
      _birthPlaceCtrl, _addressCtrl, _phoneCtrl, _emailCtrl, _religionCtrl,
      _collegeCtrl, _courseCtrl, _fatherCtrl, _fatherOccCtrl,
      _motherCtrl, _motherOccCtrl, _parentAddrCtrl, _parentPhoneCtrl,
      _emergCtrl, _emergRelCtrl, _emergPhoneCtrl, _remarksCtrl,
      _illnessesCtrl, _medicationsCtrl, _allergiesCtrl, _conditionsCtrl,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      _tabs.animateTo(0);
      return;
    }

    final companion = StudentsTableCompanion(
      studentId: Value(_sidCtrl.text.trim()),
      firstName: Value(_firstCtrl.text.trim()),
      middleName: Value(_midCtrl.text.trim().isEmpty ? null : _midCtrl.text.trim()),
      lastName: Value(_lastCtrl.text.trim()),
      suffix: Value(_suffixCtrl.text.trim().isEmpty ? null : _suffixCtrl.text.trim()),
      gender: Value(_gender),
      birthDate: Value(_birthDate),
      birthPlace: Value(_birthPlaceCtrl.text.trim().isEmpty ? null : _birthPlaceCtrl.text.trim()),
      address: Value(_addressCtrl.text.trim().isEmpty ? null : _addressCtrl.text.trim()),
      phone: Value(_phoneCtrl.text.trim().isEmpty ? null : _phoneCtrl.text.trim()),
      email: Value(_emailCtrl.text.trim().isEmpty ? null : _emailCtrl.text.trim()),
      religion: Value(_religionCtrl.text.trim().isEmpty ? null : _religionCtrl.text.trim()),
      college: Value(_collegeCtrl.text.trim()),
      course: Value(_courseCtrl.text.trim()),
      yearLevel: Value(_yearLevel),
      studentType: Value(_studentType),
      status: Value(_status),
      fatherName: Value(_fatherCtrl.text.trim().isEmpty ? null : _fatherCtrl.text.trim()),
      fatherOccupation: Value(_fatherOccCtrl.text.trim().isEmpty ? null : _fatherOccCtrl.text.trim()),
      motherName: Value(_motherCtrl.text.trim().isEmpty ? null : _motherCtrl.text.trim()),
      motherOccupation: Value(_motherOccCtrl.text.trim().isEmpty ? null : _motherOccCtrl.text.trim()),
      parentAddress: Value(_parentAddrCtrl.text.trim().isEmpty ? null : _parentAddrCtrl.text.trim()),
      parentPhone: Value(_parentPhoneCtrl.text.trim().isEmpty ? null : _parentPhoneCtrl.text.trim()),
      emergencyContact: Value(_emergCtrl.text.trim().isEmpty ? null : _emergCtrl.text.trim()),
      emergencyRelation: Value(_emergRelCtrl.text.trim().isEmpty ? null : _emergRelCtrl.text.trim()),
      emergencyPhone: Value(_emergPhoneCtrl.text.trim().isEmpty ? null : _emergPhoneCtrl.text.trim()),
      hasCumulativeRecord: Value(_hasCumulative),
      hasPsychTest: Value(_hasPsych),
      remarks: Value(_remarksCtrl.text.trim().isEmpty ? null : _remarksCtrl.text.trim()),
    );

    final ok = await ref
        .read(studentFormProvider.notifier)
        .save(companion, id: widget.studentId);

    if (ok) {
      final targetId = widget.studentId ??
          (await ref
              .read(studentsDataSourceProvider)
              .getStudentByStudentId(_sidCtrl.text.trim()))
              ?.id;

      if (targetId != null) {
        final medCompanion = MedicalHistoryTableCompanion(
          illnesses: Value(
              _illnessesCtrl.text.trim().isEmpty ? null : _illnessesCtrl.text.trim()),
          medications: Value(
              _medicationsCtrl.text.trim().isEmpty ? null : _medicationsCtrl.text.trim()),
          allergies: Value(
              _allergiesCtrl.text.trim().isEmpty ? null : _allergiesCtrl.text.trim()),
          conditions: Value(
              _conditionsCtrl.text.trim().isEmpty ? null : _conditionsCtrl.text.trim()),
        );
        await ref
            .read(medicalHistoryFormProvider(targetId).notifier)
            .save(medCompanion);
      }
    }

    if (ok && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(widget.isEdit ? 'Student updated' : 'Student added')),
      );
      context.go('/students');
    }
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(studentFormProvider);

    return Scaffold(
      backgroundColor: AppTheme.surfaceColor,
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Student' : 'Add Student'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/students'),
        ),
        bottom: TabBar(
          controller: _tabs,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Personal'),
            Tab(text: 'Academic'),
            Tab(text: 'Family'),
            Tab(text: 'Medical'),
            Tab(text: 'Other'),
          ],
        ),
      ),
      body: Form(
        key: _formKey,
        child: TabBarView(
          controller: _tabs,
          children: [
            _PersonalTab(
              sidCtrl: _sidCtrl,
              firstCtrl: _firstCtrl,
              midCtrl: _midCtrl,
              lastCtrl: _lastCtrl,
              suffixCtrl: _suffixCtrl,
              gender: _gender,
              birthDate: _birthDate,
              birthPlaceCtrl: _birthPlaceCtrl,
              addressCtrl: _addressCtrl,
              phoneCtrl: _phoneCtrl,
              emailCtrl: _emailCtrl,
              religionCtrl: _religionCtrl,
              onGenderChanged: (v) => setState(() => _gender = v),
              onBirthDateChanged: (v) => setState(() => _birthDate = v),
            ),
            _AcademicTab(
              collegeCtrl: _collegeCtrl,
              courseCtrl: _courseCtrl,
              yearLevel: _yearLevel,
              studentType: _studentType,
              status: _status,
              onYearChanged: (v) => setState(() => _yearLevel = v),
              onTypeChanged: (v) => setState(() => _studentType = v),
              onStatusChanged: (v) => setState(() => _status = v),
            ),
            _FamilyTab(
              fatherCtrl: _fatherCtrl,
              fatherOccCtrl: _fatherOccCtrl,
              motherCtrl: _motherCtrl,
              motherOccCtrl: _motherOccCtrl,
              parentAddrCtrl: _parentAddrCtrl,
              parentPhoneCtrl: _parentPhoneCtrl,
            ),
            _MedicalTab(
              illnessesCtrl: _illnessesCtrl,
              medicationsCtrl: _medicationsCtrl,
              allergiesCtrl: _allergiesCtrl,
              conditionsCtrl: _conditionsCtrl,
            ),
            _OtherTab(
              emergCtrl: _emergCtrl,
              emergRelCtrl: _emergRelCtrl,
              emergPhoneCtrl: _emergPhoneCtrl,
              hasCumulative: _hasCumulative,
              hasPsych: _hasPsych,
              remarksCtrl: _remarksCtrl,
              onCumulativeChanged: (v) => setState(() => _hasCumulative = v),
              onPsychChanged: (v) => setState(() => _hasPsych = v),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            OutlinedButton(
              onPressed: () => context.go('/students'),
              child: const Text('Cancel'),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: formState.isLoading ? null : _save,
              icon: formState.isLoading
                  ? const SizedBox(
                      width: 16, height: 16,
                      child: CircularProgressIndicator(
                          color: Colors.white, strokeWidth: 2))
                  : const Icon(Icons.save, size: 18),
              label: Text(widget.isEdit ? 'Update' : 'Save'),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Tab widgets ──────────────────────────────────────────────────────────────

class _PersonalTab extends StatelessWidget {
  final TextEditingController sidCtrl, firstCtrl, midCtrl, lastCtrl, suffixCtrl;
  final TextEditingController birthPlaceCtrl, addressCtrl, phoneCtrl, emailCtrl, religionCtrl;
  final String gender;
  final DateTime? birthDate;
  final void Function(String) onGenderChanged;
  final void Function(DateTime?) onBirthDateChanged;

  const _PersonalTab({
    required this.sidCtrl, required this.firstCtrl, required this.midCtrl,
    required this.lastCtrl, required this.suffixCtrl, required this.birthPlaceCtrl,
    required this.addressCtrl, required this.phoneCtrl, required this.emailCtrl,
    required this.religionCtrl, required this.gender, required this.birthDate,
    required this.onGenderChanged, required this.onBirthDateChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle('Student ID'),
          TextFormField(
            controller: sidCtrl,
            decoration: const InputDecoration(labelText: 'Student ID *'),
            validator: Validators.studentId,
          ),
          const SizedBox(height: 20),
          _SectionTitle('Name'),
          Row(children: [
            Expanded(child: TextFormField(
              controller: lastCtrl,
              decoration: const InputDecoration(labelText: 'Last Name *'),
              validator: (v) => Validators.required(v, 'Last name'),
            )),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(
              controller: firstCtrl,
              decoration: const InputDecoration(labelText: 'First Name *'),
              validator: (v) => Validators.required(v, 'First name'),
            )),
            const SizedBox(width: 12),
            SizedBox(width: 140, child: TextFormField(
              controller: midCtrl,
              decoration: const InputDecoration(labelText: 'Middle Name'),
            )),
            const SizedBox(width: 12),
            SizedBox(width: 100, child: TextFormField(
              controller: suffixCtrl,
              decoration: const InputDecoration(labelText: 'Suffix'),
            )),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            SizedBox(
              width: 160,
              child: DropdownButtonFormField<String>(
                value: gender,
                decoration: const InputDecoration(labelText: 'Gender *'),
                items: ['Male', 'Female', 'Other']
                    .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                    .toList(),
                onChanged: (v) => onGenderChanged(v!),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 180,
              child: InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: birthDate ?? DateTime(2000),
                    firstDate: DateTime(1970),
                    lastDate: DateTime.now(),
                  );
                  onBirthDateChanged(picked);
                },
                child: InputDecorator(
                  decoration: const InputDecoration(labelText: 'Birth Date'),
                  child: Text(
                    birthDate == null
                        ? 'Select date'
                        : '${birthDate!.year}-${birthDate!.month.toString().padLeft(2,'0')}-${birthDate!.day.toString().padLeft(2,'0')}',
                    style: TextStyle(
                        color: birthDate == null ? Colors.grey : null),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(
              controller: birthPlaceCtrl,
              decoration: const InputDecoration(labelText: 'Birth Place'),
            )),
          ]),
          const SizedBox(height: 16),
          TextFormField(
            controller: addressCtrl,
            decoration: const InputDecoration(labelText: 'Address'),
          ),
          const SizedBox(height: 12),
          Row(children: [
            Expanded(child: TextFormField(
              controller: phoneCtrl,
              decoration: const InputDecoration(labelText: 'Phone'),
              validator: Validators.phone,
            )),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: 'Email'),
            )),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(
              controller: religionCtrl,
              decoration: const InputDecoration(labelText: 'Religion'),
            )),
          ]),
        ],
      ),
    );
  }
}

class _AcademicTab extends StatelessWidget {
  final TextEditingController collegeCtrl, courseCtrl;
  final String yearLevel, studentType, status;
  final void Function(String) onYearChanged, onTypeChanged, onStatusChanged;

  const _AcademicTab({
    required this.collegeCtrl, required this.courseCtrl,
    required this.yearLevel, required this.studentType, required this.status,
    required this.onYearChanged, required this.onTypeChanged, required this.onStatusChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle('Academic Information'),
          Row(children: [
            Expanded(child: TextFormField(
              controller: collegeCtrl,
              decoration: const InputDecoration(labelText: 'College *'),
              validator: (v) => Validators.required(v, 'College'),
            )),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(
              controller: courseCtrl,
              decoration: const InputDecoration(labelText: 'Course *'),
              validator: (v) => Validators.required(v, 'Course'),
            )),
          ]),
          const SizedBox(height: 16),
          Row(children: [
            SizedBox(
              width: 160,
              child: DropdownButtonFormField<String>(
                value: yearLevel,
                decoration: const InputDecoration(labelText: 'Year Level *'),
                items: ['1st Year', '2nd Year', '3rd Year', '4th Year', '5th Year']
                    .map((y) => DropdownMenuItem(value: y, child: Text(y)))
                    .toList(),
                onChanged: (v) => onYearChanged(v!),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 200,
              child: DropdownButtonFormField<String>(
                value: studentType,
                decoration: const InputDecoration(labelText: 'Student Type *'),
                items: StudentType.all
                    .map((t) => DropdownMenuItem(
                        value: t, child: Text(StudentType.label(t))))
                    .toList(),
                onChanged: (v) => onTypeChanged(v!),
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 160,
              child: DropdownButtonFormField<String>(
                value: status,
                decoration: const InputDecoration(labelText: 'Status *'),
                items: ['active', 'inactive', 'graduated', 'dropped']
                    .map((s) => DropdownMenuItem(
                        value: s, child: Text(s[0].toUpperCase() + s.substring(1))))
                    .toList(),
                onChanged: (v) => onStatusChanged(v!),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

class _FamilyTab extends StatelessWidget {
  final TextEditingController fatherCtrl, fatherOccCtrl, motherCtrl,
      motherOccCtrl, parentAddrCtrl, parentPhoneCtrl;

  const _FamilyTab({
    required this.fatherCtrl, required this.fatherOccCtrl,
    required this.motherCtrl, required this.motherOccCtrl,
    required this.parentAddrCtrl, required this.parentPhoneCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle("Father's Information"),
          Row(children: [
            Expanded(child: TextFormField(controller: fatherCtrl,
                decoration: const InputDecoration(labelText: "Father's Name"))),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: fatherOccCtrl,
                decoration: const InputDecoration(labelText: 'Occupation'))),
          ]),
          const SizedBox(height: 20),
          _SectionTitle("Mother's Information"),
          Row(children: [
            Expanded(child: TextFormField(controller: motherCtrl,
                decoration: const InputDecoration(labelText: "Mother's Name"))),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: motherOccCtrl,
                decoration: const InputDecoration(labelText: 'Occupation'))),
          ]),
          const SizedBox(height: 20),
          _SectionTitle("Parent Contact"),
          Row(children: [
            Expanded(child: TextFormField(controller: parentAddrCtrl,
                decoration: const InputDecoration(labelText: 'Parent Address'))),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: parentPhoneCtrl,
                decoration: const InputDecoration(labelText: 'Parent Phone'))),
          ]),
        ],
      ),
    );
  }
}

class _OtherTab extends StatelessWidget {
  final TextEditingController emergCtrl, emergRelCtrl, emergPhoneCtrl, remarksCtrl;
  final bool hasCumulative, hasPsych;
  final void Function(bool) onCumulativeChanged, onPsychChanged;

  const _OtherTab({
    required this.emergCtrl, required this.emergRelCtrl, required this.emergPhoneCtrl,
    required this.remarksCtrl, required this.hasCumulative, required this.hasPsych,
    required this.onCumulativeChanged, required this.onPsychChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle('Emergency Contact'),
          Row(children: [
            Expanded(child: TextFormField(controller: emergCtrl,
                decoration: const InputDecoration(labelText: 'Contact Name'))),
            const SizedBox(width: 12),
            SizedBox(width: 160, child: TextFormField(controller: emergRelCtrl,
                decoration: const InputDecoration(labelText: 'Relation'))),
            const SizedBox(width: 12),
            Expanded(child: TextFormField(controller: emergPhoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone'))),
          ]),
          const SizedBox(height: 20),
          _SectionTitle('Record Status'),
          Row(children: [
            Expanded(child: CheckboxListTile(
              title: const Text('Has Cumulative Record'),
              subtitle: const Text('Student submitted cumulative form'),
              value: hasCumulative,
              onChanged: (v) => onCumulativeChanged(v ?? false),
              contentPadding: EdgeInsets.zero,
            )),
            Expanded(child: CheckboxListTile(
              title: const Text('Has Psychological Test'),
              subtitle: const Text('Student completed psych test'),
              value: hasPsych,
              onChanged: (v) => onPsychChanged(v ?? false),
              contentPadding: EdgeInsets.zero,
            )),
          ]),
          const SizedBox(height: 16),
          _SectionTitle('Remarks'),
          TextFormField(
            controller: remarksCtrl,
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Remarks / Notes',
              alignLabelWithHint: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _MedicalTab extends StatelessWidget {
  final TextEditingController illnessesCtrl, medicationsCtrl,
      allergiesCtrl, conditionsCtrl;

  const _MedicalTab({
    required this.illnessesCtrl,
    required this.medicationsCtrl,
    required this.allergiesCtrl,
    required this.conditionsCtrl,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle('Medical History'),
          TextFormField(
            controller: illnessesCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Illnesses / Diagnoses',
              alignLabelWithHint: true,
              hintText: 'e.g. Asthma, Hypertension',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: medicationsCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Current Medications',
              alignLabelWithHint: true,
              hintText: 'e.g. Salbutamol 2mg',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: allergiesCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Allergies',
              alignLabelWithHint: true,
              hintText: 'e.g. Penicillin, peanuts',
            ),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: conditionsCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Other Conditions / Notes',
              alignLabelWithHint: true,
            ),
          ),
        ],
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
