import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthLocalDataSource {
  static const _tokenKey = 'auth_token';

  final FlutterSecureStorage storage;

  AuthLocalDataSource({required this.storage});

  Future<void> saveToken(String token) async {
    await storage.write(key: _tokenKey, value: token);
  }

  Future<String?> getToken() async => storage.read(key: _tokenKey);

  Future<void> deleteToken() async => storage.delete(key: _tokenKey);
}
