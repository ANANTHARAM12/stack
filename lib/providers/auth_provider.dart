import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  String? _token;
  bool _isLoading = false;

  String? get token => _token;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _token != null;

  AuthProvider() {
    _loadToken();
  }

  Future<void> _loadToken() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('jwt_token');
    notifyListeners();
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      _token = await _apiService.login(email, password);
      if (_token != null) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('jwt_token', _token!);
      }
    } catch (e) {
      _token = null;
    }

    _isLoading = false;
    notifyListeners();
    return _token != null;
  }

  Future<String?> signup(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      final error = await _apiService.signup(email, password);
      return error;
    } catch (e) {
      return e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
    _token = null;
    notifyListeners();
  }
}
