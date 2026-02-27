import 'package:flutter/material.dart';
import '../models/analysis_model.dart';
import '../services/api_service.dart';
import 'auth_provider.dart';

class AnalysisProvider with ChangeNotifier {
  late ApiService _apiService;
  bool _isLoading = false;
  AnalysisResult? _currentResult;
  List<AnalysisResult> _history = [];

  bool get isLoading => _isLoading;
  AnalysisResult? get currentResult => _currentResult;
  List<AnalysisResult> get history => _history;

  AnalysisProvider(AuthProvider? authProvider) {
    _apiService = ApiService(authProvider?.token);
  }

  void update(AuthProvider authProvider) {
    _apiService = ApiService(authProvider.token);
    if (authProvider.isAuthenticated) {
      fetchHistory();
    } else {
      _history = [];
      _currentResult = null;
    }
    notifyListeners();
  }

  Future<bool> analyzeVideo(String url) async {
    _isLoading = true;
    notifyListeners();

    try {
      _currentResult = await _apiService.analyzeVideo(url);
      if (_currentResult != null) {
        _history.insert(0, _currentResult!); // Add to local history
      }
      return _currentResult != null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchHistory() async {
    _isLoading = true;
    notifyListeners();

    try {
      _history = await _apiService.getHistory();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
