import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config.dart';
import 'auth_service.dart';

class ApiException implements Exception {
  final int status;
  final String code;
  final String message;
  ApiException(this.status, this.code, this.message);

  @override
  String toString() => message;
}

class ApiClient {
  /// Sends a request with the access token. On 401, refreshes once and retries.
  static Future<http.Response> send(String method, String path,
      {Map<String, dynamic>? body}) async {
    var res = await _once(method, path, body);
    if (res.statusCode == 401 && await AuthService.refresh()) {
      res = await _once(method, path, body);
    }
    return res;
  }

  static Future<http.Response> _once(
      String method, String path, Map<String, dynamic>? body) async {
    final token = await AuthService.accessToken();
    final uri = Uri.parse('$apiBase$path');
    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
    try {
      final future = method == 'GET'
          ? http.get(uri, headers: headers)
          : http.post(uri, headers: headers, body: jsonEncode(body ?? {}));
      return await future.timeout(const Duration(seconds: 10));
    } catch (_) {
      throw ApiException(0, 'network', 'Could not reach the server. Is the backend running?');
    }
  }

  /// Turns a non-2xx response into an ApiException using the backend's {code, message}.
  static ApiException errorFrom(http.Response res) {
    try {
      final j = jsonDecode(res.body) as Map<String, dynamic>;
      return ApiException(res.statusCode, j['code'] as String? ?? 'error',
          j['message'] as String? ?? 'Something went wrong.');
    } catch (_) {
      return ApiException(res.statusCode, 'error', 'Something went wrong.');
    }
  }
}