// import 'dart:convert';
// import 'package:http/http.dart' as http;

// // API Service class
// class ApiService {
//   final String baseUrl =
//       "https://your-backend-api-url.com"; // Replace with your actual base URL

//   // Method to fetch student data
//   Future<StudentData> fetchStudentData(String studentId) async {
//     final response = await http.get(Uri.parse('$baseUrl/student/$studentId'));

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       return StudentData.fromJson(data);
//     } else {
//       throw Exception('Failed to load student data');
//     }
//   }
// }

// // Student data model
// class StudentData {
//   final String name;
//   final double balance;

//   StudentData({required this.name, required this.balance});

//   factory StudentData.fromJson(Map<String, dynamic> json) {
//     return StudentData(
//       name: json['name'],
//       balance: json['balance'].toDouble(),
//     );
//   }
// }
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student_data.dart';

class ApiService {
  static const String baseUrl =
      'http://localhost:3000/api/students'; // Ensure this is pointing to the correct port

  static Future<StudentData> fetchStudentData(String studentId) async {
    final response =
        await http.get(Uri.parse('$baseUrl/$studentId')); // Updated URL

    if (response.statusCode == 200) {
      return StudentData.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load student data');
    }
  }
}
