import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../core/models/signup_request.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  SignupRequest? _user;
  bool _isLoading = false;
  String? _error;

  SignupRequest? get user => _user;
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

      _user = await _authService.signUp(
        name: name,
        phoneNumber: phoneNumber,
        birthDate: birthDate,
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

      final result = await _authService.verifyPhone(
        phoneNumber: phoneNumber,
        verificationCode: verificationCode,
      );

      _isLoading = false;
      notifyListeners();

      return result;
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

      await _authService.requestVerificationCode(phoneNumber);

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
