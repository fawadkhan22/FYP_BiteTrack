// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class AllOrdersPage extends StatefulWidget {
//   const AllOrdersPage({super.key});

//   @override
//   State<AllOrdersPage> createState() => _AllOrdersPageState();
// }

// class _AllOrdersPageState extends State<AllOrdersPage> {
//   List<dynamic> orders = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchAllOrders();
//   }

//   Future<void> fetchAllOrders() async {
//     final url = Uri.parse('http://localhost:3000/api/orders/all');

//     try {
//       final response = await http.get(url);

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         setState(() {
//           orders = data['orders'];
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load orders');
//       }
//     } catch (e) {
//       print('❌ Error fetching orders: $e');
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   Widget _buildOrderCard(Map<String, dynamic> order) {
//     final student = order['studentId'];
//     final createdAt =
//         DateTime.tryParse(order['createdAt'] ?? '') ?? DateTime.now();
//     final items = List<Map<String, dynamic>>.from(order['items'] ?? []);

//     return Card(
//       elevation: 2,
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               '👤 Student: ${student != null ? student['name'] ?? 'Unknown' : 'Unknown'}',
//               style: const TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 4),
//             Text('📅 Date: ${createdAt.toLocal().toString().split('.')[0]}'),
//             const SizedBox(height: 4),
//             const Text(
//               '🛒 Items:',
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             ...items.map((item) {
//               final foodItem = item['foodItemId'];
//               final quantity = item['quantity'] ?? 0;
//               final name =
//                   foodItem != null ? foodItem['name'] ?? 'Unknown' : 'Unknown';
//               final points = foodItem != null
//                   ? foodItem['points']?.toString() ?? '0'
//                   : '0';

//               return Text('• $name (x$quantity) - $points pts');
//             }).toList(),
//             const SizedBox(height: 4),
//             Text('💰 Total Points: ${order['totalPoints'] ?? 0}'),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('📋 All Orders'),
//         backgroundColor: Colors.blue,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : orders.isEmpty
//               ? const Center(child: Text('No orders found.'))
//               : ListView.builder(
//                   itemCount: orders.length,
//                   itemBuilder: (context, index) {
//                     return _buildOrderCard(orders[index]);
//                   },
//                 ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class AllOrdersPage extends StatefulWidget {
  const AllOrdersPage({super.key});

  @override
  State<AllOrdersPage> createState() => _AllOrdersPageState();
}

class _AllOrdersPageState extends State<AllOrdersPage> {
  List<dynamic> orders = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAllOrders();
  }

  Future<void> fetchAllOrders() async {
    final url = Uri.parse('http://localhost:3000/api/orders/all');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          orders = data['orders'];
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load orders');
      }
    } catch (e) {
      debugPrint('Error fetching orders: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  Widget _buildOrderCard(Map<String, dynamic> order) {
    final student = order['studentId'];
    final createdAt =
        DateTime.tryParse(order['createdAt'] ?? '') ?? DateTime.now();
    final items = List<Map<String, dynamic>>.from(order['items'] ?? []);

    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Student Name Row
            Row(
              children: [
                const Icon(Icons.person, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  student != null ? student['name'] ?? 'Unknown' : 'Unknown',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.deepPurple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Date Row
            Row(
              children: [
                const Icon(Icons.calendar_today, color: Colors.blueGrey),
                const SizedBox(width: 8),
                Text(
                  createdAt.toLocal().toString().split('.')[0],
                  style: const TextStyle(color: Colors.black87),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Items Title
            Row(
              children: const [
                Icon(Icons.shopping_cart, color: Colors.orange),
                SizedBox(width: 8),
                Text(
                  'Items:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Items List
            ...items.map((item) {
              final foodItem = item['foodItemId'];
              final quantity = item['quantity'] ?? 0;
              final name =
                  foodItem != null ? foodItem['name'] ?? 'Unknown' : 'Unknown';
              final points = foodItem != null
                  ? foodItem['points']?.toString() ?? '0'
                  : '0';

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(Icons.food_bank, size: 18, color: Colors.grey),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '$name (x$quantity) - $points pts',
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),

            const SizedBox(height: 12),

            // Total Points Row
            Row(
              children: [
                const Icon(Icons.monetization_on, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  'Total Points: ${order['totalPoints'] ?? 0}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF3366FF), Color(0xFF00CCFF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: AppBar(
            title: const Text('All Orders'),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
              ? const Center(
                  child: Text(
                    'No orders found.',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : RefreshIndicator(
                  onRefresh: fetchAllOrders,
                  child: ListView.builder(
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      return _buildOrderCard(orders[index]);
                    },
                  ),
                ),
    );
  }
}
