import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  String? _currentUser;
  bool _isLoading = false;

  String? get currentUser => _currentUser;
  bool get isLoading => _isLoading;

  Future<void> checkLoginStatus() async {
    _currentUser = await _authService.getCurrentUser();
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    final success = await _authService.login(username, password);

    if (success) {
      _currentUser = username;
    }

    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<bool> register(String username, String password) async {
    _isLoading = true;
    notifyListeners();

    final success = await _authService.register(username, password);

    _isLoading = false;
    notifyListeners();

    return success;
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }

  Future<bool> isLoggedIn() async {
    return await _authService.isLoggedIn();
  }
}
