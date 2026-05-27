import 'dart:convert';

import 'package:http/http.dart' as http;

import '../error/exceptions.dart';
import '../utils/app_constants.dart';
import '../utils/token_storage.dart';

class ApiClient {
  final http.Client httpClient;
  final TokenStorage tokenStorage;

  ApiClient({
    required this.httpClient,
    required this.tokenStorage,
  });

  Uri _uri(String endpoint) => Uri.parse('${AppConstants.baseUrl}$endpoint');

  Future<Map<String, String>> _headers({bool protected = false}) async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (protected) {
      final token = await tokenStorage.getToken();
      if (token == null || token.isEmpty) {
        throw const ServerException.unauthorized();
      }
      headers['Authorization'] = 'Bearer $token';
    }

    return headers;
  }

  Future<dynamic> get(String endpoint, {bool protected = false}) async {
    final response = await httpClient.get(
      _uri(endpoint),
      headers: await _headers(protected: protected),
    );
    return _handleResponse(response);
  }

  Future<dynamic> post(
      String endpoint, {
        Map<String, dynamic>? body,
        bool protected = false,
      }) async {
    final response = await httpClient.post(
      _uri(endpoint),
      headers: await _headers(protected: protected),
      body: jsonEncode(body ?? <String, dynamic>{}),
    );
    return _handleResponse(response);
  }

  Future<dynamic> put(
      String endpoint, {
        Map<String, dynamic>? body,
        bool protected = false,
      }) async {
    final response = await httpClient.put(
      _uri(endpoint),
      headers: await _headers(protected: protected),
      body: jsonEncode(body ?? <String, dynamic>{}),
    );
    return _handleResponse(response);
  }

  Future<dynamic> delete(String endpoint, {bool protected = false}) async {
    final response = await httpClient.delete(
      _uri(endpoint),
      headers: await _headers(protected: protected),
    );
    return _handleResponse(response);
  }

  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body.isEmpty ? null : jsonDecode(response.body);

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    }

    final message = body is Map<String, dynamic>
        ? (body['message']?.toString() ?? 'Error en la petición')
        : 'Error en la petición';

    throw ServerException(message: message, statusCode: statusCode);
  }
}
