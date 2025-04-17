import 'package:flutter/material.dart';
import '../services/auth/dto/login_request.dart';

class AuthProvider with ChangeNotifier {
  LoginRequest? _user;
  bool _isLoading = false;
  String? _error;

  LoginRequest? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> signUp({
    required String name,
    required String phoneNumber,
    required String birthDate,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = LoginRequest(
        username: name,
        phone: phoneNumber,
        loginType: 'phone',
        password: '',
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  Future<bool> verifyPhone({
    required String phoneNumber,
    required String verificationCode,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _isLoading = false;
      notifyListeners();

      return true;
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      return false;
    }
  }

  Future<void> requestVerificationCode(String phoneNumber) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
