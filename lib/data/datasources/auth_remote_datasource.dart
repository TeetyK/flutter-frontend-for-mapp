import 'package:dio/dio.dart';

import '../models/user_model.dart';

class AuthRemoteDataSource {
  final Dio dio;
  final String baseUrl;

  AuthRemoteDataSource({required this.dio, required this.baseUrl});

  void setAuthToken(String? token) {
    if (token != null && token.isNotEmpty) {
      dio.options.headers['Authorization'] = 'Bearer $token';
    } else {
      dio.options.headers.remove('Authorization');
    }
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await dio.post('/api/v1/auth/login', data: {
      'email': email,
      'password': password,
    });
    return res.data as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    final res = await dio.post('/api/v1/auth/register', data: {
      'name': name,
      'email': email,
      'phone': phone,
      'password': password,
    });
    return res.data as Map<String, dynamic>;
  }

  Future<UserModel> getProfile(String token) async {
    setAuthToken(token);
    final res = await dio.get('/api/v1/users/me');
    return UserModel.fromJson(res.data as Map<String, dynamic>);
  }

  Future<void> logout(String token) async {
    setAuthToken(token);
    await dio.post('/api/v1/auth/logout');
  }
}
