import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();

  AppUser? _admin;
  AppUser? get admin => _admin;
  bool get isAdminLoggedIn => _admin != null;

  bool isLoading = false;
  String? errorMessage;

  Future<bool> signIn(String email, String password) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      _admin = await _authService.signInAdmin(email: email, password: password);
      isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      errorMessage = 'بيانات الدخول غير صحيحة أو الحساب غير مخوّل';
      isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> signOut() async {
    await _authService.signOut();
    _admin = null;
    notifyListeners();
  }
}
