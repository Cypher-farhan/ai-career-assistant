import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final int statusCode;
  final String message;
  ApiException(this.statusCode, this.message);
  @override
  String toString() => message;
}

class ApiService {
  Future<Map<String, dynamic>> put(String url, Map<String, dynamic> body) async => _decode(await http.put(Uri.parse(url), headers: {'Content-Type': 'application/json'}, body: jsonEncode(body)).timeout(const Duration(seconds: 20)));
  Future<Map<String, dynamic>> delete(String url) async => _decode(await http.delete(Uri.parse(url)).timeout(const Duration(seconds: 20)));
  Future<Map<String, dynamic>> get(String url) async => _decode(await http.get(Uri.parse(url)).timeout(const Duration(seconds: 20)));
  Future<Map<String, dynamic>> post(String url, Map<String, dynamic> body) async => _decode(await http.post(Uri.parse(url), headers: {'Content-Type': 'application/json'}, body: jsonEncode(body)).timeout(const Duration(seconds: 20)));
  Map<String, dynamic> _decode(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(response.statusCode, 'Server error (${response.statusCode}): ${response.body}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
