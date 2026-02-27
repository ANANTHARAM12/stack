import 'package:flutter/foundation.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/analysis_model.dart';

class ApiService {
  final String? _token;

  ApiService([this._token]);

  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:8000';
    } else {
      return 'http://localhost:8000'; // For Emulator
    }
  }

  Map<String, String> get _headers {
    final headers = {'Content-Type': 'application/json'};
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  Future<String?> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/token'),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: {'username': email, 'password': password},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['access_token'];
    }
    return null;
  }

  Future<String?> signup(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (response.statusCode == 200) {
      return null; // Success
    } else {
      final data = jsonDecode(response.body);
      return data['detail'] ?? data['msg'] ?? 'Signup failed';
    }
  }

  Future<AnalysisResult?> analyzeVideo(String url) async {
    final response = await http.post(
      Uri.parse('$baseUrl/analysis/'),
      headers: _headers,
      body: jsonEncode({'video_url': url}),
    );

    if (response.statusCode == 200) {
      return AnalysisResult.fromJson(jsonDecode(response.body));
    }
    return null;
  }

  Future<List<AnalysisResult>> getHistory() async {
    final response = await http.get(
      Uri.parse('$baseUrl/analysis/history'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((item) => AnalysisResult.fromJson(item)).toList();
    }
    return [];
  }
}
