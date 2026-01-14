import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student_data.dart';

class StudentService {
  static const String baseUrl = 'http://localhost:3000/api/students';

  // Method for fetching student data
  static Future<StudentData> fetchStudentData(String studentId) async {
    final response = await http.get(Uri.parse('$baseUrl/$studentId'));
    if (response.statusCode == 200) {
      return StudentData.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load student data');
    }
  }

  // Method for logging in with RFID
  Future<Map<String, dynamic>?> loginWithRFID(String rfid) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login-rfid'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'rfid': rfid}),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        // Store all relevant student data
        String studentId = data['student']['id'];
        String studentName = data['student']['name'];
        double studentBalance = data['student']['balance'];
        String studentParentId = data['student']['parentId'];

        print("*********" + response.body);

        // Print all student data
        print("✅ RFID Login Success: Student Service Page");
        print("Student ID: $studentId");
        print("Name: $studentName");
        print("Balance: \$${studentBalance}");
        print("Parent ID: $studentParentId");

        return data;
      } else {
        return null;
      }
    } catch (e) {
      print('Login error: $e');
      return null;
    }
  }
}
