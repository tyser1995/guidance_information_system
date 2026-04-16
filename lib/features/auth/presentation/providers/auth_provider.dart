import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../injection_container.dart';
import '../../domain/entities/user_entity.dart';
import '../../../../database/app_database.dart';

// ─── Session State ────────────────────────────────────────────────────────────

class AuthState {
  final UserEntity? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  bool get isAuthenticated => user != null;
  bool get isSuperAdmin => user?.isSuperAdmin ?? false;

  AuthState copyWith({
    UserEntity? user,
    bool? isLoading,
    String? error,
    bool clearUser = false,
    bool clearError = false,
  }) {
    return AuthState(
      user: clearUser ? null : (user ?? this.user),
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => const AuthState();

  Future<bool> login(String username, String password) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final ds = ref.read(authDataSourceProvider);
      final userData = await ds.login(username.trim(), password);

      if (userData == null) {
        state = state.copyWith(
          isLoading: false,
          error: 'Invalid username or password. Account may be locked after 5 attempts.',
        );
        return false;
      }

      final entity = _mapToEntity(userData);
      state = AuthState(user: entity, isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Login failed: ${e.toString()}',
      );
      return false;
    }
  }

  void logout() {
    state = const AuthState();
  }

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
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(AuthNotifier.new);

// Convenience
final currentUserProvider = Provider<UserEntity?>((ref) {
  return ref.watch(authProvider).user;
});

final isSuperAdminProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isSuperAdmin;
});
