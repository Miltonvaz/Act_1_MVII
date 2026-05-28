import 'package:http/http.dart' as http;
import 'dart:developer';

class ConsecionariaApi {
  final http.Client client;
  final String baseUrl;
  String? _token;

  ConsecionariaApi({required this.client, required this.baseUrl});

  void setToken(String? token) {
    _token = token;
    log('🔐 Token actualizado en ConsecionariaApi: $_token');
  }

  Map<String, String> _getHeaders() {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };

    if (_token != null && _token!.isNotEmpty) {

      headers['Authorization'] = 'Bearer $_token';
    }

    return headers;
  }

  Future<http.Response> get(String endpoint) {
    return client.get(
      Uri.parse('$baseUrl$endpoint'),
      headers: _getHeaders(),
    );
  }

  Future<http.Response> post(String endpoint, dynamic body) {
    log('🚀 Enviando POST a $endpoint con Headers: ${_getHeaders()}');
    return client.post(
      Uri.parse('$baseUrl$endpoint'),
      body: body,
      headers: _getHeaders(),
    );
  }

  Future<http.Response> put(String endpoint, dynamic body) {
    return client.put(
      Uri.parse('$baseUrl$endpoint'),
      body: body,
      headers: _getHeaders(),
    );
  }

  Future<http.Response> delete(String endpoint) {
    return client.delete(
      Uri.parse('$baseUrl$endpoint'),
      headers: _getHeaders(),
    );
  }
}