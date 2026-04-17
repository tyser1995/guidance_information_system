import 'package:equatable/equatable.dart';

class StudentEntity extends Equatable {
  final String id;
  final String studentId;
  final String firstName;
  final String? middleName;
  final String lastName;
  final String? suffix;
  final String gender;
  final DateTime? birthDate;
  final String? birthPlace;
  final String? address;
  final String? phone;
  final String? email;
  final String? religion;
  final String nationality;
  final String college;
  final String course;
  final String yearLevel;
  final String studentType;
  final String status;
  final String? fatherName;
  final String? fatherOccupation;
  final String? motherName;
  final String? motherOccupation;
  final String? parentAddress;
  final String? parentPhone;
  final String? emergencyContact;
  final String? emergencyRelation;
  final String? emergencyPhone;
  final bool hasCumulativeRecord;
  final bool hasPsychTest;
  final String? counselorId;
  final String? remarks;
  final String? profileImageUrl;
  final DateTime? enrolledAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  const StudentEntity({
    required this.id,
    required this.studentId,
    required this.firstName,
    this.middleName,
    required this.lastName,
    this.suffix,
    required this.gender,
    this.birthDate,
    this.birthPlace,
    this.address,
    this.phone,
    this.email,
    this.religion,
    this.nationality = 'Filipino',
    required this.college,
    required this.course,
    required this.yearLevel,
    required this.studentType,
    this.status = 'active',
    this.fatherName,
    this.fatherOccupation,
    this.motherName,
    this.motherOccupation,
    this.parentAddress,
    this.parentPhone,
    this.emergencyContact,
    this.emergencyRelation,
    this.emergencyPhone,
    this.hasCumulativeRecord = false,
    this.hasPsychTest = false,
    this.counselorId,
    this.remarks,
    this.profileImageUrl,
    this.enrolledAt,
    required this.createdAt,
    required this.updatedAt,
  });

  String get fullName {
    final parts = [firstName];
    if (middleName != null && middleName!.isNotEmpty) parts.add(middleName!);
    parts.add(lastName);
    if (suffix != null && suffix!.isNotEmpty) parts.add(suffix!);
    return parts.join(' ');
  }

  String get displayName => '$lastName, $firstName${middleName != null ? ' ${middleName![0]}.' : ''}';

  bool get isActive => status == 'active';
  bool get needsAttention => !hasCumulativeRecord || !hasPsychTest;

  @override
  List<Object?> get props => [id, studentId, firstName, lastName, college, course];
}
