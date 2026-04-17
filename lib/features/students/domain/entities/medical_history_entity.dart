import 'package:equatable/equatable.dart';

class MedicalHistoryEntity extends Equatable {
  final String id;
  final String studentId;
  final String? illnesses;
  final String? medications;
  final String? allergies;
  final String? conditions;
  final DateTime createdAt;
  final DateTime updatedAt;

  const MedicalHistoryEntity({
    required this.id,
    required this.studentId,
    this.illnesses,
    this.medications,
    this.allergies,
    this.conditions,
    required this.createdAt,
    required this.updatedAt,
  });

  bool get isEmpty =>
      (illnesses == null || illnesses!.isEmpty) &&
      (medications == null || medications!.isEmpty) &&
      (allergies == null || allergies!.isEmpty) &&
      (conditions == null || conditions!.isEmpty);

  @override
  List<Object?> get props => [id, studentId];
}
