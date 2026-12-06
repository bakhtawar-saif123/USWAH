import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

import '../config.dart';

class AuthException implements Exception {
  final String message;
  AuthException(this.message);

  @override
  String toString() => message;
}

class AuthService {
  static const _storage = FlutterSecureStorage();
  static Future<bool>? _refreshing;

  static Future<void> register({
    required String email,
    required String password,
    required bool consent,
    String? displayName,
  }) async {
    final res = await _post('/auth/register', {
      'email': email,
      'password': password,
      'consent': consent,
      if (displayName != null && displayName.isNotEmpty)
        'displayName': displayName,
    });
    if (res.statusCode != 201 && res.statusCode != 200) _throwFrom(res);
    await _saveTokens(res.body);
  }

  static Future<void> login({
    required String email,
    required String password,
  }) async {
    final res = await _post('/auth/login', {
      'email': email,
      'password': password,
    });
    if (res.statusCode != 200) _throwFrom(res);
    await _saveTokens(res.body);
  }

  static Future<void> logout() async {
    await _storage.delete(key: 'accessToken');
    await _storage.delete(key: 'refreshToken');
  }

  static Future<String?> accessToken() => _storage.read(key: 'accessToken');

  /// Refresh tokens rotate, so only one refresh may run at a time.
  static Future<bool> refresh() {
    return _refreshing ??= _doRefresh().whenComplete(() => _refreshing = null);
  }

  static Future<bool> _doRefresh() async {
    final token = await _storage.read(key: 'refreshToken');
    if (token == null) return false;
    final res = await http.post(
      Uri.parse('$apiBase/auth/refresh'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'refreshToken': token}),
    );
    if (res.statusCode != 200) {
      await logout();
      return false;
    }
    await _saveTokens(res.body);
    return true;
  }

  static Future<void> _saveTokens(String body) async {
    final data = jsonDecode(body) as Map<String, dynamic>;
    await _storage.write(key: 'accessToken', value: data['accessToken'] as String);
    await _storage.write(key: 'refreshToken', value: data['refreshToken'] as String);
  }

  static Future<http.Response> _post(String path, Map<String, dynamic> body) async {
    try {
      return await http
          .post(
            Uri.parse('$apiBase$path'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 10));
    } catch (_) {
      throw AuthException('Could not reach the server. Is the backend running?');
    }
  }

  static Never _throwFrom(http.Response res) {
    String message = 'Something went wrong. Please try again.';
    try {
      final body = jsonDecode(res.body) as Map<String, dynamic>;
      message = body['message'] as String? ?? message;
    } catch (_) {}
    throw AuthException(message);
  }
}