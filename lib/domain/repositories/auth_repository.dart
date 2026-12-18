import '../entities/user.dart';

abstract class AuthRepository {
  Future<({String token, User user})> login(String email, String password);
  Future<({String token, User user})> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  });
  Future<void> logout();
  Future<bool> isLoggedIn();
  Future<String?> getToken();
  Future<User?> getCurrentUser();
}
