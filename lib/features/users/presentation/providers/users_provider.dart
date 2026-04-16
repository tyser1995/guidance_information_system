import 'package:drift/drift.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../../../database/app_database.dart';
import '../../../auth/domain/entities/user_entity.dart';

// ─── Users list ───────────────────────────────────────────────────────────────

final usersListProvider = FutureProvider<List<UserEntity>>((ref) async {
  final ds = ref.watch(authDataSourceProvider);
  final rows = await ds.getAllUsers();
  return rows.map(_mapToEntity).toList();
});

// ─── User form state ─────────────────────────────────────────────────────────

class UserFormState {
  final bool isLoading;
  final String? error;
  final String? successMessage;

  const UserFormState({
    this.isLoading = false,
    this.error,
    this.successMessage,
  });
}

class UsersNotifier extends Notifier<UserFormState> {
  @override
  UserFormState build() => const UserFormState();

  Future<bool> createUser({
    required String username,
    required String password,
    required String role,
    required String fullName,
    String? email,
    String? college,
  }) async {
    state = const UserFormState(isLoading: true);
    try {
      final ds = ref.read(authDataSourceProvider);
      await ds.createUser(
        username: username,
        password: password,
        role: role,
        fullName: fullName,
        email: email,
        college: college,
      );
      ref.invalidate(usersListProvider);
      state = const UserFormState(successMessage: 'User created successfully');
      return true;
    } catch (e) {
      state = UserFormState(error: 'Failed to create user: $e');
      return false;
    }
  }

  Future<bool> updateUser({
    required String id,
    required String fullName,
    required String role,
    String? email,
    String? college,
    required bool isActive,
  }) async {
    state = const UserFormState(isLoading: true);
    try {
      final ds = ref.read(authDataSourceProvider);
      await ds.updateUser(UsersTableCompanion(
        id: Value(id),
        fullName: Value(fullName),
        role: Value(role),
        email: Value(email),
        college: Value(college),
        isActive: Value(isActive),
      ));
      ref.invalidate(usersListProvider);
      state = const UserFormState(successMessage: 'User updated');
      return true;
    } catch (e) {
      state = UserFormState(error: 'Update failed: $e');
      return false;
    }
  }

  Future<bool> changePassword(String userId, String newPassword) async {
    state = const UserFormState(isLoading: true);
    try {
      final ds = ref.read(authDataSourceProvider);
      await ds.changePassword(userId, newPassword);
      state = const UserFormState(successMessage: 'Password changed');
      return true;
    } catch (e) {
      state = UserFormState(error: 'Failed: $e');
      return false;
    }
  }

  Future<void> toggleStatus(String userId, bool isActive) async {
    try {
      final ds = ref.read(authDataSourceProvider);
      await ds.toggleUserStatus(userId, isActive);
      ref.invalidate(usersListProvider);
    } catch (e) {
      state = UserFormState(error: 'Failed: $e');
    }
  }
}

final usersNotifierProvider =
    NotifierProvider<UsersNotifier, UserFormState>(UsersNotifier.new);

UserEntity _mapToEntity(UsersTableData d) => UserEntity(
      id: d.id,
      username: d.username,
      role: d.role,
      fullName: d.fullName,
      email: d.email,
      college: d.college,
      isActive: d.isActive,
      lastLogin: d.lastLogin,
      createdAt: d.createdAt,
    );
