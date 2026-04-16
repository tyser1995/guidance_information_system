import 'package:equatable/equatable.dart';

class CounselingSessionEntity extends Equatable {
  final String id;
  final String studentId;
  final String counselorId;
  final String sessionType;
  final String concern;
  final String sessionDate;
  final String? startTime;
  final String? endTime;
  final String status;
  final String? notes;
  final String? interventions;
  final String? recommendations;
  final bool requiresFollowUp;
  final String? followUpDate;
  final int sessionNumber;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Optional joined data
  final String? studentName;
  final String? counselorName;

  const CounselingSessionEntity({
    required this.id,
    required this.studentId,
    required this.counselorId,
    required this.sessionType,
    required this.concern,
    required this.sessionDate,
    this.startTime,
    this.endTime,
    required this.status,
    this.notes,
    this.interventions,
    this.recommendations,
    this.requiresFollowUp = false,
    this.followUpDate,
    this.sessionNumber = 1,
    required this.createdAt,
    required this.updatedAt,
    this.studentName,
    this.counselorName,
  });

  bool get isScheduled => status == 'scheduled';
  bool get isCompleted => status == 'completed';

  @override
  List<Object?> get props => [id, studentId, sessionDate, status];
}
