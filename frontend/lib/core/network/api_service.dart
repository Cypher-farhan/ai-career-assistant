import 'dart:convert';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';
class ApiService extends GetxService {
  final http.Client _client;
  ApiService({http.Client? client}) : _client = client ?? http.Client();
  Future<dynamic> getApi(String url) async {
    try {
      final response = await _client.get(Uri.parse(url), headers: {'Accept': 'application/json'}).timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) throw Exception('Server error: ${response.statusCode}');
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on TimeoutException { throw Exception('Request timed out.'); }
    on http.ClientException { throw Exception('Unable to connect to server.'); }
  }
  @override
  void onClose() { _client.close(); super.onClose(); }
}
