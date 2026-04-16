import 'package:equatable/equatable.dart';

class PsychTestEntity extends Equatable {
  final String id;
  final String studentId;
  final String testType;
  final String schoolYear;
  final String semester;
  final String status;
  final DateTime? testDate;
  final DateTime? interpretedAt;
  final String? rawScores;
  final String? anxietyLevel;
  final String? depressionLevel;
  final String? stressLevel;
  final String? selfEsteemLevel;
  final double? totalScore;
  final String? overallInterpretation;
  final String? casScale;
  final bool needsCounseling;
  final String? administeredBy;
  final String? interpretedBy;
  final String? remarks;
  final DateTime createdAt;
  final DateTime updatedAt;

  const PsychTestEntity({
    required this.id,
    required this.studentId,
    required this.testType,
    required this.schoolYear,
    required this.semester,
    required this.status,
    this.testDate,
    this.interpretedAt,
    this.rawScores,
    this.anxietyLevel,
    this.depressionLevel,
    this.stressLevel,
    this.selfEsteemLevel,
    this.totalScore,
    this.overallInterpretation,
    this.casScale,
    this.needsCounseling = false,
    this.administeredBy,
    this.interpretedBy,
    this.remarks,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isPending => status == 'pending';
  bool get isInterpreted => status == 'interpreted';

  @override
  List<Object?> get props =>
      [id, studentId, testType, schoolYear, semester, status];
}
