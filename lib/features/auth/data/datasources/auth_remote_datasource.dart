import 'package:drift/drift.dart' show Value;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/password_hasher.dart';
import '../../../../database/app_database.dart';
import 'auth_datasource.dart';

class AuthRemoteDataSource implements AuthDataSource {
  final SupabaseClient _client;
  final _uuid = const Uuid();

  AuthRemoteDataSource(this._client);

  static const _table = 'users';

  // ─── Mapper ─────────────────────────────────────────────────────────────────

  UsersTableData _fromRow(Map<String, dynamic> r) => UsersTableData(
        id: r['id'] as String,
        username: r['username'] as String,
        passwordHash: r['password_hash'] as String,
        salt: r['salt'] as String? ?? '',
        role: r['role'] as String,
        fullName: r['full_name'] as String,
        email: r['email'] as String?,
        college: r['college'] as String?,
        isActive: r['is_active'] as bool? ?? true,
        lastLogin: r['last_login'] == null
            ? null
            : DateTime.parse(r['last_login'] as String),
        loginAttempts: r['login_attempts'] as int? ?? 0,
        createdAt: r['created_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['created_at'] as String),
        updatedAt: r['updated_at'] == null
            ? DateTime.now()
            : DateTime.parse(r['updated_at'] as String),
      );

  // ─── Auth ────────────────────────────────────────────────────────────────────

  @override
  Future<UsersTableData?> login(String username, String password) async {
    try {
      final res = await _client
          .from(_table)
          .select()
          .eq('username', username)
          .eq('is_active', true)
          .maybeSingle();
      if (res == null) return null;

      final user = _fromRow(res);
      if (user.loginAttempts >= 5) {
        AppLogger.warning('Account locked (remote): $username');
        return null;
      }

      final valid =
          PasswordHasher.verify(password, user.salt, user.passwordHash);
      if (!valid) {
        await _client.from(_table).update({
          'login_attempts': user.loginAttempts + 1,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('id', user.id);
        return null;
      }

      await _client.from(_table).update({
        'login_attempts': 0,
        'last_login': DateTime.now().toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
      }).eq('id', user.id);

      return user.copyWith(loginAttempts: 0, lastLogin: Value(DateTime.now()));
    } catch (e) {
      AppLogger.error('Remote login failed: $e');
      return null;
    }
  }

  @override
  Future<UsersTableData?> getUserById(String id) async {
    final res =
        await _client.from(_table).select().eq('id', id).maybeSingle();
    return res == null ? null : _fromRow(res);
  }

  @override
  Future<List<UsersTableData>> getAllUsers() async {
    final res =
        await _client.from(_table).select().order('full_name', ascending: true);
    return res.map<UsersTableData>(_fromRow).toList();
  }

  @override
  Future<UsersTableData> createUser({
    required String username,
    required String password,
    required String role,
    required String fullName,
    String? email,
    String? college,
  }) async {
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hash(password, salt);
    final id = _uuid.v4();
    final now = DateTime.now().toIso8601String();

    await _client.from(_table).insert({
      'id': id,
      'username': username,
      'password_hash': hash,
      'salt': salt,
      'role': role,
      'full_name': fullName,
      'email': email,
      'college': college,
      'is_active': true,
      'login_attempts': 0,
      'created_at': now,
      'updated_at': now,
    });

    return (await getUserById(id))!;
  }

  @override
  Future<void> updateUser(UsersTableCompanion companion) async {
    final updates = <String, dynamic>{
      'updated_at': DateTime.now().toIso8601String(),
    };
    if (companion.fullName.present) updates['full_name'] = companion.fullName.value;
    if (companion.email.present) updates['email'] = companion.email.value;
    if (companion.college.present) updates['college'] = companion.college.value;
    if (companion.role.present) updates['role'] = companion.role.value;

    await _client.from(_table).update(updates).eq('id', companion.id.value);
  }

  @override
  Future<void> changePassword(String userId, String newPassword) async {
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hash(newPassword, salt);
    await _client.from(_table).update({
      'password_hash': hash,
      'salt': salt,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', userId);
  }

  @override
  Future<void> toggleUserStatus(String userId, bool isActive) async {
    await _client.from(_table).update({
      'is_active': isActive,
      'updated_at': DateTime.now().toIso8601String(),
    }).eq('id', userId);
  }
}
