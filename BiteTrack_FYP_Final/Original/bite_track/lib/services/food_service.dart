// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import '../config/api_config.dart';
// import '../models/food_item.dart';

// class FoodService {
//   Future<List<FoodItem>> fetchFoodItems() async {
//     final response =
//         await http.get(Uri.parse('${ApiConfig.baseUrl}/food-items'));

//     if (response.statusCode == 200) {
//       final List data = jsonDecode(response.body);
//       return data.map((e) => FoodItem.fromJson(e)).toList();
//     } else {
//       throw Exception('Failed to load food items');
//     }
//   }

//   Future<Map<String, dynamic>?> placeOrder(
//     String studentId,
//     List<Map<String, dynamic>> items,
//   ) async {
//     final response = await http.post(
//       Uri.parse('${ApiConfig.baseUrl}/orders/place'),
//       headers: {'Content-Type': 'application/json'},
//       body: jsonEncode({'studentId': studentId, 'items': items}),
//     );

//     print('Order response status: ${response.statusCode}');
//     print('Order response body: ${response.body}');

//     if (response.statusCode == 200) {
//       return jsonDecode(response.body);
//     } else {
//       return {
//         'success': false,
//         'message': 'Server error (${response.statusCode})',
//       };
//     }
//   }
// }

// ************************************************

// lib/services/food_service.dart

import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/food_item.dart';

class FoodService {
  static const String baseUrl =
      'http://localhost:3000/api'; // replace with your backend URL

  // Fetch food items for student order menu (using FoodItem model)
  Future<List<FoodItem>> fetchFoodItems() async {
    final response =
        await http.get(Uri.parse('${ApiConfig.baseUrl}/food-items'));

    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      return data.map((e) => FoodItem.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load food items');
    }
  }

  // Place order (for student)
  Future<Map<String, dynamic>?> placeOrder(
    String studentId,
    List<Map<String, dynamic>> items,
  ) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/orders/place'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'studentId': studentId, 'items': items}),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return {
        'success': false,
        'message': 'Server error (${response.statusCode})',
      };
    }
  }

  // STATIC METHODS for restrictions (used by RestrictFoodItemPage)
  static Future<List<dynamic>> getAllItems() async {
    final response =
        await http.get(Uri.parse('${ApiConfig.baseUrl}/food-items'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load food items');
    }
  }

  static Future<List<String>> getRestrictedItems(
      String parentId, String studentId) async {
    final response = await http.get(
      Uri.parse(
          '${ApiConfig.baseUrl}/parents/$parentId/$studentId/restrictions'),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return List<String>.from(data['restrictedItemIds']);
    } else {
      throw Exception('Failed to load restricted items');
    }
  }

  static Future<bool> setRestrictions(
      String parentId, String studentId, List<String> itemIds) async {
    final response = await http.post(
      Uri.parse('${ApiConfig.baseUrl}/parents/$parentId/$studentId/restrict'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'itemIds': itemIds}),
    );

    return response.statusCode == 200;
  }

  Future<void> restrictMultipleItems({
    required String parentId,
    required String studentId,
    required List<String> foodItemIds,
  }) async {
    final url = Uri.parse(
        'http://localhost:3000/api/parents/$parentId/$studentId/restrict-multiple');

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'foodItemIds': foodItemIds}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to restrict items: ${response.body}');
    }
  }

  Future<void> unrestrictMultipleItems({
    required String parentId,
    required String studentId,
    required List<String> foodItemIds,
  }) async {
    final url = Uri.parse(
        'http://localhost:3000/api/parents/$parentId/$studentId/unrestrict-multiple');

    final response = await http.delete(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'foodItemIds': foodItemIds}),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to unrestrict items: ${response.body}');
    }
  }

  Future<List<FoodItem>> fetchRestrictedFoodItems(
      String parentId, String studentId) async {
    final url = Uri.parse('$baseUrl/parents/$parentId/$studentId/restrictions');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> itemsJson = data['restrictedItems'] ?? [];
      return itemsJson.map((json) => FoodItem.fromJson(json)).toList();
    } else {
      throw Exception(
          'Failed to load restricted items. Status code: ${response.statusCode}');
    }
  }

  Future<List<FoodItem>> fetchUnrestrictedFoodItems(
      String parentId, String studentId) async {
    final url = Uri.parse('$baseUrl/parents/$parentId/$studentId/unrestricted');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> itemsJson = data['unrestrictedItems'] ?? [];

      return itemsJson.map((json) => FoodItem.fromJson(json)).toList();
    } else {
      throw Exception(
          'Failed to load unrestricted items. Status code: ${response.statusCode}');
    }
  }
}
