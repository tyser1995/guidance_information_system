import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/utils/app_logger.dart';
import '../../../../core/utils/password_hasher.dart';
import '../../../../database/app_database.dart';
import 'auth_datasource.dart';

class AuthLocalDataSource implements AuthDataSource {
  final AppDatabase _db;
  final _uuid = const Uuid();

  AuthLocalDataSource(this._db);

  Future<UsersTableData?> login(String username, String password) async {
    final query = _db.select(_db.usersTable)
      ..where((t) => t.username.equals(username) & t.isActive.equals(true));
    final user = await query.getSingleOrNull();

    if (user == null) return null;

    // Check lockout
    if (user.loginAttempts >= 5) {
      AppLogger.warning('Account locked: $username');
      return null;
    }

    final valid = PasswordHasher.verify(password, user.salt, user.passwordHash);

    if (!valid) {
      await (_db.update(_db.usersTable)
            ..where((t) => t.id.equals(user.id)))
          .write(UsersTableCompanion(
        loginAttempts: Value(user.loginAttempts + 1),
        updatedAt: Value(DateTime.now()),
      ));
      return null;
    }

    // Reset attempts & record last login
    await (_db.update(_db.usersTable)
          ..where((t) => t.id.equals(user.id)))
        .write(UsersTableCompanion(
      loginAttempts: const Value(0),
      lastLogin: Value(DateTime.now()),
      updatedAt: Value(DateTime.now()),
    ));

    return user;
  }

  Future<UsersTableData?> getUserById(String id) async {
    final query = _db.select(_db.usersTable)
      ..where((t) => t.id.equals(id));
    return query.getSingleOrNull();
  }

  Future<List<UsersTableData>> getAllUsers() async {
    return (_db.select(_db.usersTable)
          ..orderBy([(t) => OrderingTerm.asc(t.fullName)]))
        .get();
  }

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

    await _db.into(_db.usersTable).insert(
          UsersTableCompanion.insert(
            id: id,
            username: username,
            passwordHash: hash,
            salt: Value(salt),
            role: role,
            fullName: fullName,
            email: Value(email),
            college: Value(college),
            isActive: const Value(true),
            createdAt: Value(DateTime.now()),
          ),
        );

    return (await getUserById(id))!;
  }

  Future<void> updateUser(UsersTableCompanion companion) async {
    await (_db.update(_db.usersTable)
          ..where((t) => t.id.equals(companion.id.value)))
        .write(companion.copyWith(updatedAt: Value(DateTime.now())));
  }

  Future<void> changePassword(
      String userId, String newPassword) async {
    final salt = PasswordHasher.generateSalt();
    final hash = PasswordHasher.hash(newPassword, salt);
    await (_db.update(_db.usersTable)
          ..where((t) => t.id.equals(userId)))
        .write(UsersTableCompanion(
      passwordHash: Value(hash),
      salt: Value(salt),
      updatedAt: Value(DateTime.now()),
    ));
  }

  Future<void> toggleUserStatus(String userId, bool isActive) async {
    await (_db.update(_db.usersTable)
          ..where((t) => t.id.equals(userId)))
        .write(UsersTableCompanion(
      isActive: Value(isActive),
      updatedAt: Value(DateTime.now()),
    ));
  }
}
