import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/register_usecase.dart';

class AuthNotifier extends ChangeNotifier {
  final AuthRepository _repository;
  final LoginUseCase _login;
  final RegisterUseCase _register;
  final LogoutUseCase _logout;

  String? _token;
  User? _user;
  bool _isLoading = false;
  bool _isAuthenticated = false;

  AuthNotifier({
    required AuthRepository repository,
    required LoginUseCase login,
    required RegisterUseCase register,
    required LogoutUseCase logout,
  })  : _repository = repository,
        _login = login,
        _register = register,
        _logout = logout;

  String? get token => _token;
  User? get user => _user;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _isAuthenticated && _token != null;

  Future<bool> init() async {
    final loggedIn = await _repository.isLoggedIn();
    if (!loggedIn) return false;
    _token = await _repository.getToken();
    _user = await _repository.getCurrentUser();
    _isAuthenticated = true;
    notifyListeners();
    return true;
  }

  Future<bool> login(String email, String password) async {
    _setLoading(true);
    try {
      final result = await _login(email, password);
      _token = result.token;
      _user = result.user;
      _isAuthenticated = true;
      _setLoading(false);
      return true;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    _setLoading(true);
    try {
      final result = await _register(
        name: name,
        email: email,
        phone: phone,
        password: password,
      );
      _token = result.token;
      _user = result.user;
      _isAuthenticated = true;
      _setLoading(false);
      return true;
    } catch (e) {
      _setLoading(false);
      return false;
    }
  }

  Future<void> logout() async {
    await _logout();
    _token = null;
    _user = null;
    _isAuthenticated = false;
    notifyListeners();
  }

  void _setLoading(bool v) {
    _isLoading = v;
    notifyListeners();
  }
}
