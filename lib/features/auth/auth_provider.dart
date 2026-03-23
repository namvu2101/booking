import 'package:flutter/material.dart';
import 'auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool isLoading = true;
  bool isLoggedIn = false;

  AuthProvider() {
    _authService.authStateChanges().listen((user) {
      isLoggedIn = user != null;
      isLoading = false;
      notifyListeners();
    });
  }

  Future<void> login(String email, String password) async {
    await _authService.login(email, password);
  }

  Future<void> loginWithGoogle() async {
    await _authService.signInWithGoogle();
  }

  Future<void> loginWithApple() async {
    await _authService.signInWithApple();
  }

  Future<void> logout() async {
    await _authService.logout();
  }
}
