import '../../../domain/entities/user.dart';
import '../../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl({required this.remote, required this.local});

  @override
  Future<({String token, User user})> login(String email, String password) async {
    // Mock: รอ backend Go พร้อมแล้วเปลี่ยนเป็น remote.login จริง
    await Future.delayed(const Duration(seconds: 1)); // จำลอง latency

    if (email == 'test@bank.com' && password == '123456') {
      const token = 'mock_access_token_123';
      await local.saveToken(token);
      remote.setAuthToken(token);
      return (
        token: token,
        user: const User(id: '1', name: 'ทดสอบ ลูกค้า', email: 'test@bank.com', phone: '0812345678'),
      );
    }

    throw Exception('อีเมลหรือรหัสผ่านไม่ถูกต้อง');
  }

  @override
  Future<({String token, User user})> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    const token = 'mock_access_token_123';
    await local.saveToken(token);
    remote.setAuthToken(token);
    return (
      token: token,
      user: User(id: '2', name: name, email: email, phone: phone),
    );
  }

  @override
  Future<void> logout() async {
    await local.deleteToken();
    remote.setAuthToken(null);
  }

  @override
  Future<bool> isLoggedIn() async {
    final token = await local.getToken();
    return token != null && token.isNotEmpty;
  }

  @override
  Future<String?> getToken() => local.getToken();

  @override
  Future<User?> getCurrentUser() async {
    // Mock user สำหรับทดสอบ
    return const User(id: '1', name: 'ทดสอบ ลูกค้า', email: 'test@bank.com', phone: '0812345678');
  }
}
