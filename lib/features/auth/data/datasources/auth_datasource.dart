import '../../../../database/app_database.dart';

abstract class AuthDataSource {
  Future<UsersTableData?> login(String username, String password);
  Future<UsersTableData?> getUserById(String id);
  Future<List<UsersTableData>> getAllUsers();
  Future<UsersTableData> createUser({
    required String username,
    required String password,
    required String role,
    required String fullName,
    String? email,
    String? college,
  });
  Future<void> updateUser(UsersTableCompanion companion);
  Future<void> changePassword(String userId, String newPassword);
  Future<void> toggleUserStatus(String userId, bool isActive);
}
