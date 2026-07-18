import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../services/auth_service.dart';
import '../../services/user_service.dart';

class AuthController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final UserService _userService = UserService();
  String? _userName;

  String? get userName => _userName;

  bool isLoading = false;

  Future<bool> login(String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      await _authService.login(email: email, password: password);

      return true;
    } catch (e) {
      debugPrint(e.toString());

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String name, String email, String password) async {
    try {
      isLoading = true;
      notifyListeners();

      final user = await _authService.register(
        email: email,
        password: password,
      );

      if (user != null) {
        await _userService.createUser(uid: user.uid, name: name, email: email);
      }

      return true;
    } catch (e) {
      debugPrint(e.toString());

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> resetPassword(String email) async {
    try {
      isLoading = true;
      notifyListeners();

      await _authService.resetPassword(email);

      return true;
    } catch (e) {
      debugPrint(e.toString());

      return false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  bool get isLoggedIn {
    return _authService.currentUser != null;
  }

  Future<void> logout() async {
    await _authService.logout();

    notifyListeners();
  }

  User? get currentUser {
    return _authService.currentUser;
  }

  Future<void> loadUserName() async {
    final user = currentUser;

    if (user != null) {
      _userName = await _userService.getUserName(user.uid);
      notifyListeners();
    }
  }

  Future<void> updateProfile({
    required String name,
    required String bio,
    required String github,
    required String portfolio,
  }) async {
    final user = currentUser;

    if (user == null) return;

    await _userService.updateUser(
      uid: user.uid,
      name: name,
      bio: bio,
      github: github,
      portfolio: portfolio,
    );

    _userName = name;

    notifyListeners();
  }
}
