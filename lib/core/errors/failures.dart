import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

class DatabaseFailure extends Failure {
  const DatabaseFailure(super.message);
}

class ValidationFailure extends Failure {
  final Map<String, String> errors;
  const ValidationFailure(super.message, {this.errors = const {}});

  @override
  List<Object?> get props => [message, errors];
}

class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

class NotFoundFailure extends Failure {
  const NotFoundFailure(super.message);
}

class BackupFailure extends Failure {
  const BackupFailure(super.message);
}

class PermissionFailure extends Failure {
  const PermissionFailure([String message = 'Insufficient permissions'])
      : super(message);
}

class FileFailure extends Failure {
  const FileFailure(super.message);
}
