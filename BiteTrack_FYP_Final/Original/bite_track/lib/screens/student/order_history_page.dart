// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:intl/intl.dart';

// import '../../providers/student_provider.dart';
// import '../../services/order_service.dart';

// class OrderHistoryPage extends StatefulWidget {
//   const OrderHistoryPage({super.key});

//   @override
//   State<OrderHistoryPage> createState() => _OrderHistoryPageState();
// }

// class _OrderHistoryPageState extends State<OrderHistoryPage> {
//   bool loading = true;
//   List<dynamic> orders = [];

//   @override
//   void initState() {
//     super.initState();
//     _fetchOrderHistory();
//   }

//   Future<void> _fetchOrderHistory() async {
//     try {
//       final studentId = Provider.of<StudentProvider>(context, listen: false).id;
//       final fetchedOrders = await OrderService().getOrdersByStudent(studentId!);

//       setState(() {
//         orders = fetchedOrders;
//         loading = false;
//       });
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('❌ Failed to load orders: $e')),
//       );
//       setState(() {
//         loading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('🧾 Order History'),
//         backgroundColor: Colors.cyan[200],
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : orders.isEmpty
//               ? const Center(
//                   child: Text(
//                     'No orders found.',
//                     style: TextStyle(fontSize: 18),
//                   ),
//                 )
//               : ListView.builder(
//                   itemCount: orders.length,
//                   itemBuilder: (context, index) {
//                     final order = orders[index];
//                     final orderDate = DateFormat('yyyy-MM-dd – kk:mm')
//                         .format(DateTime.parse(order['createdAt']));
//                     final items = order['items']
//                         .map<String>((item) =>
//                             '${item['foodItemId']['name']} (x${item['quantity']})')
//                         .toList();

//                     return Card(
//                       margin: const EdgeInsets.symmetric(
//                           horizontal: 16, vertical: 8),
//                       child: ListTile(
//                         title: Text('🗓️ $orderDate'),
//                         subtitle: Text('🧺 Items: ${items.join(', ')}'),
//                         trailing: Text(
//                           '💰 ${order['totalPoints']} pts',
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';

import '../../providers/student_provider.dart';
import '../../services/order_service.dart';

class OrderHistoryPage extends StatefulWidget {
  const OrderHistoryPage({super.key});

  @override
  State<OrderHistoryPage> createState() => _OrderHistoryPageState();
}

class _OrderHistoryPageState extends State<OrderHistoryPage> {
  bool loading = true;
  List<dynamic> orders = [];

  @override
  void initState() {
    super.initState();
    _fetchOrderHistory();
  }

  Future<void> _fetchOrderHistory() async {
    try {
      final studentId = Provider.of<StudentProvider>(context, listen: false).id;
      final fetchedOrders = await OrderService().getOrdersByStudent(studentId!);

      setState(() {
        orders = fetchedOrders;
        loading = false;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load orders: $e')),
      );
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order History'),
        backgroundColor: Colors.cyan[200],
        elevation: 4,
        centerTitle: true,
      ),
      // Set the page background color here
      backgroundColor: const Color(0xFFF7F8FF),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
              ? const Center(
                  child: Text(
                    'No orders found.',
                    style: TextStyle(fontSize: 18, color: Colors.black54),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  itemCount: orders.length,
                  itemBuilder: (context, index) {
                    final order = orders[index];
                    final orderDate = DateFormat('MMM dd, yyyy • hh:mm a')
                        .format(DateTime.parse(order['createdAt']));
                    final items = order['items']
                        .map<String>((item) =>
                            '${item['foodItemId']['name']} ×${item['quantity']}')
                        .toList();

                    return Card(
                      color:
                          Colors.white, // White background for card container
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 3,
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        leading: CircleAvatar(
                          backgroundColor: Colors.cyan.shade100,
                          child: const Icon(
                            Icons.receipt_long,
                            color: Colors.cyan,
                          ),
                        ),
                        title: Text(
                          orderDate,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            items.join(', '),
                            style: TextStyle(
                                color: Colors.grey.shade700, fontSize: 14),
                          ),
                        ),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.cyan.shade100,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.local_activity,
                                color: Colors.cyan,
                                size: 18,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${order['totalPoints']} pts',
                                style: const TextStyle(
                                  color: Colors.cyan,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
