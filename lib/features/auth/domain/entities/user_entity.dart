import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String username;
  final String role;
  final String fullName;
  final String? email;
  final String? college;
  final bool isActive;
  final DateTime? lastLogin;
  final DateTime createdAt;

  const UserEntity({
    required this.id,
    required this.username,
    required this.role,
    required this.fullName,
    this.email,
    this.college,
    required this.isActive,
    this.lastLogin,
    required this.createdAt,
  });

  bool get isSuperAdmin => role == 'super_admin';
  bool get isCounselor => role == 'counselor';
  bool get isStaff => role == 'staff';

  @override
  List<Object?> get props =>
      [id, username, role, fullName, email, college, isActive];
}
