import 'dart:convert';
import 'package:http/http.dart' as http;

class OrderService {
  final String baseUrl = 'http://localhost:3000/api/orders'; // Change if needed

  Future<List<dynamic>> getOrdersByStudent(String studentId) async {
    final response = await http.get(Uri.parse('$baseUrl/student/$studentId'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data['orders'] ?? [];
    } else {
      throw Exception('Failed to fetch order history');
    }
  }
}
