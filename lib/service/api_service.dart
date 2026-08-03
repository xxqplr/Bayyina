import 'package:http/http.dart' as http;
import 'dart:convert';
import '../session.dart';

class ApiService {
  static const String baseUrl = "https://h66sc1v2-8000.euw.devtunnels.ms/api";

  Map<String, String> get _headers {
    final headers = {
      "Content-Type": "application/json",
      "Accept": "application/json",
    };
    final token = Session().authToken;
    if (token != null) {
      headers["Authorization"] = "Bearer $token";
    }
    return headers;
  }

  Future<Map<String, dynamic>> post(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      final response = await http.post(url, headers: _headers, body: jsonEncode(body));
      return _processResponse(response);
    } catch (e) {
      throw Exception('response: $e');
    }
  }

  Future<Map<String, dynamic>> get(String endpoint) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      final response = await http.get(url, headers: _headers);
      return _processResponse(response);
    } catch (e) {
      throw Exception('response: $e');
    }
  }

  Future<Map<String, dynamic>> put(String endpoint, Map<String, dynamic> body) async {
    final url = Uri.parse('$baseUrl$endpoint');
    try {
      final response = await http.put(url, headers: _headers, body: jsonEncode(body));
      return _processResponse(response);
    } catch (e) {
      throw Exception('response: $e');
    }
  }

  Map<String, dynamic> _processResponse(http.Response response) {
    final data = jsonDecode(response.body);
    data['status_code'] = response.statusCode;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return data;
    }
    throw Exception(data["detail"] ?? "Request failed");
  }
}