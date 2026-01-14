import 'dart:convert';
import 'package:http/http.dart' as http;

class ParentApi {
  static const String _baseUrl = 'http://localhost:3000/api/parents';

  // Signup method
  static Future<http.Response> signup({
    required String name,
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/signup');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
      }),
    );

    return response;
  }

  // Login method
  static Future<http.Response> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_baseUrl/login');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    return response;
  }

  // Get low balance alerts
  static Future<List<dynamic>> getLowBalanceAlerts(String parentId) async {
    final url = Uri.parse('$_baseUrl/$parentId/low-balance-alerts');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['students']; // List of low balance students
    } else {
      throw Exception('Failed to fetch low balance alerts');
    }
  }
}
