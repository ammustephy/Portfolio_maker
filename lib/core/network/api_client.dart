import 'dart:convert';
import 'dart:io';
import 'package:airotrack/core/errors/failures.dart';

class ApiResponse<T> {
  final bool success;
  final T? data;
  final String? message;
  final String? error;

  ApiResponse({
    required this.success,
    this.data,
    this.message,
    this.error,
  });

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(dynamic) fromJsonT) {
    return ApiResponse<T>(
      success: json['success'] ?? false,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'],
      error: json['error'] is Map ? json['error']['message'] : json['error']?.toString(),
    );
  }
}

class ApiClient {
  static const String _defaultBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:5000/api/v1',
  );

  final String baseUrl;
  final HttpClient _httpClient;
  String? _authToken;

  ApiClient({
    String? baseUrl,
    HttpClient? httpClient,
  })  : baseUrl = baseUrl ?? _defaultBaseUrl,
        _httpClient = httpClient ?? HttpClient();

  void setAuthToken(String token) {
    _authToken = token;
  }

  void clearAuthToken() {
    _authToken = null;
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    return _sendRequest('GET', endpoint);
  }

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    return _sendRequest('POST', endpoint, body: body);
  }

  Future<Map<String, dynamic>> patch(String endpoint, Map<String, dynamic> body) async {
    return _sendRequest('PATCH', endpoint, body: body);
  }

  Future<Map<String, dynamic>> delete(String endpoint) async {
    return _sendRequest('DELETE', endpoint);
  }

  Future<Map<String, dynamic>> _sendRequest(
    String method,
    String endpoint, {
    Map<String, dynamic>? body,
  }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final request = await _httpClient.openUrl(method, uri).timeout(const Duration(seconds: 15));

      request.headers.set('content-type', 'application/json');
      request.headers.set('accept', 'application/json');
      request.headers.set('x-request-id', DateTime.now().millisecondsSinceEpoch.toString());

      if (_authToken != null && _authToken!.isNotEmpty) {
        request.headers.set('authorization', 'Bearer $_authToken');
      }

      if (body != null) {
        request.write(jsonEncode(body));
      }

      final response = await request.close().timeout(const Duration(seconds: 15));
      final responseBody = await response.transform(utf8.decoder).join();

      if (response.statusCode >= 200 && response.statusCode < 300) {
        return jsonDecode(responseBody) as Map<String, dynamic>;
      } else if (response.statusCode == 401) {
        throw const AuthFailure('Session expired or unauthorized. Please log in again.');
      } else {
        final decoded = jsonDecode(responseBody);
        final errorMessage = decoded['error']?['message'] ?? 'API request failed with status ${response.statusCode}';
        throw ServerFailure(errorMessage, code: response.statusCode.toString());
      }
    } on SocketException catch (e) {
      throw NetworkFailure('Unable to connect to SHOWFOLIO server: ${e.message}');
    } on AuthFailure {
      rethrow;
    } on ServerFailure {
      rethrow;
    } catch (e) {
      throw ServerFailure('Unexpected network error: $e');
    }
  }
}
