// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class StudentDetailPage extends StatefulWidget {
//   const StudentDetailPage({super.key});

//   @override
//   State<StudentDetailPage> createState() => _StudentDetailPageState();
// }

// class _StudentDetailPageState extends State<StudentDetailPage> {
//   late String studentId;
//   late String name;
//   late double balance;
//   late String parentId;
//   List orders = [];
//   bool isLoading = true;
//   bool hasValidArgs = true;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();

//     final args = ModalRoute.of(context)?.settings.arguments;
//     if (args != null && args is Map<String, dynamic>) {
//       studentId = args['studentId'];
//       name = args['name'];
//       balance = (args['balance'] ?? 0).toDouble();
//       parentId = args['parentId'];
//       fetchOrderHistory();
//     } else {
//       setState(() {
//         hasValidArgs = false;
//         isLoading = false;
//       });
//     }
//   }

//   Future<void> fetchOrderHistory() async {
//     try {
//       final response = await http.get(
//         Uri.parse('http://localhost:3000/api/orders/student/$studentId'),
//       );

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         setState(() {
//           orders = data['orders'];
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load orders');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   void onManageFoodItemsPressed() {
//     Navigator.pushNamed(
//       context,
//       '/restrict-food',
//       arguments: {
//         'studentId': studentId,
//         'parentId': parentId,
//         'name': name,
//         'balance': balance,
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!hasValidArgs) {
//       return Scaffold(
//         appBar: AppBar(
//           title: const Text('Invalid Data'),
//           backgroundColor: Colors.red,
//         ),
//         body: const Center(
//           child: Text('Missing or invalid student data.'),
//         ),
//       );
//     }

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('$name\'s Profile'),
//         backgroundColor: Colors.green,
//         elevation: 0,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: Column(
//                 children: [
//                   Card(
//                     elevation: 3,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 name,
//                                 style: const TextStyle(
//                                     fontSize: 22, fontWeight: FontWeight.bold),
//                               ),
//                               const SizedBox(height: 6),
//                               Text(
//                                 'Balance: ${balance.toStringAsFixed(2)} pts',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: Colors.grey.shade700,
//                                 ),
//                               ),
//                             ],
//                           ),
//                           ElevatedButton.icon(
//                             onPressed: onManageFoodItemsPressed,
//                             icon: const Icon(Icons.fastfood_rounded),
//                             label: const Text("Manage"),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.green,
//                               foregroundColor: Colors.black,
//                               elevation: 2,
//                               // padding: const EdgeInsets.symmetric(
//                               //     horizontal: 18, vertical: 12),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               textStyle: const TextStyle(
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 24),
//                   const Align(
//                     alignment: Alignment.centerLeft,
//                     child: Text(
//                       'Order History',
//                       style:
//                           TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                     ),
//                   ),
//                   const SizedBox(height: 12),
//                   Expanded(
//                     child: orders.isEmpty
//                         ? const Center(child: Text('No orders found.'))
//                         : ListView.builder(
//                             itemCount: orders.length,
//                             itemBuilder: (context, index) {
//                               final order = orders[index];
//                               final date = DateTime.parse(order['createdAt'])
//                                   .toLocal()
//                                   .toString()
//                                   .split(' ')[0];

//                               final List<Widget> itemWidgets =
//                                   (order['items'] as List).map<Widget>((item) {
//                                 final itemName =
//                                     item['foodItemId']['name'] ?? 'Unknown';
//                                 final quantity = item['quantity'] ?? 1;
//                                 final points =
//                                     item['foodItemId']['points'] ?? 0;

//                                 return Padding(
//                                   padding:
//                                       const EdgeInsets.symmetric(vertical: 2),
//                                   child: Row(
//                                     children: [
//                                       const Icon(Icons.circle,
//                                           size: 6, color: Colors.grey),
//                                       const SizedBox(width: 6),
//                                       Expanded(
//                                         child: Text(
//                                           '$itemName x$quantity - $points pts',
//                                           style:
//                                               const TextStyle(fontSize: 14.5),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 );
//                               }).toList();

//                               return Card(
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 elevation: 2,
//                                 margin: const EdgeInsets.symmetric(vertical: 8),
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(12.0),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         'Date: $date',
//                                         style: const TextStyle(
//                                             fontWeight: FontWeight.w600,
//                                             fontSize: 15),
//                                       ),
//                                       const SizedBox(height: 8),
//                                       ...itemWidgets,
//                                       const Divider(),
//                                       Align(
//                                         alignment: Alignment.bottomRight,
//                                         child: Text(
//                                           'Total: -${order['totalPoints']} pts',
//                                           style: const TextStyle(
//                                             color: Colors.redAccent,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               );
//                             },
//                           ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class StudentDetailPage extends StatefulWidget {
  const StudentDetailPage({super.key});

  @override
  State<StudentDetailPage> createState() => _StudentDetailPageState();
}

class _StudentDetailPageState extends State<StudentDetailPage> {
  late String studentId;
  late String name;
  late double balance;
  late String parentId;
  List orders = [];
  bool isLoading = true;
  bool hasValidArgs = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Map<String, dynamic>) {
      studentId = args['studentId'];
      name = args['name'];
      balance = (args['balance'] ?? 0).toDouble();
      parentId = args['parentId'];
      fetchOrderHistory();
    } else {
      setState(() {
        hasValidArgs = false;
        isLoading = false;
      });
    }
  }

  Future<void> fetchOrderHistory() async {
    try {
      final response = await http.get(
        Uri.parse('http://localhost:3000/api/orders/student/$studentId'),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          orders = data['orders'];
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load orders');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  void onManageFoodItemsPressed() {
    Navigator.pushNamed(
      context,
      '/restrict-food',
      arguments: {
        'studentId': studentId,
        'parentId': parentId,
        'name': name,
        'balance': balance,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!hasValidArgs) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Invalid Data'),
          backgroundColor: Colors.red,
        ),
        body: const Center(
          child: Text('Missing or invalid student data.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text('$name\'s Profile'),
        elevation: 2,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.green, Colors.lightGreen],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.green.withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Balance: ${balance.toStringAsFixed(2)} pts',
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: onManageFoodItemsPressed,
                          icon: const Icon(Icons.fastfood_rounded),
                          label: const Text("Manage"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.green.shade800,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Order History',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: orders.isEmpty
                        ? const Center(
                            child: Text('No orders found.',
                                style: TextStyle(fontSize: 16)),
                          )
                        : ListView.builder(
                            itemCount: orders.length,
                            itemBuilder: (context, index) {
                              final order = orders[index];
                              final date = DateTime.parse(order['createdAt'])
                                  .toLocal()
                                  .toString()
                                  .split(' ')[0];

                              final List<Widget> itemWidgets =
                                  (order['items'] as List).map<Widget>((item) {
                                final itemName =
                                    item['foodItemId']['name'] ?? 'Unknown';
                                final quantity = item['quantity'] ?? 1;
                                final points =
                                    item['foodItemId']['points'] ?? 0;

                                return Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.circle,
                                          size: 6, color: Colors.grey),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          '$itemName x$quantity - $points pts',
                                          style:
                                              const TextStyle(fontSize: 14.5),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              }).toList();

                              return Card(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 3,
                                color: Colors.grey.shade50,
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                child: Padding(
                                  padding: const EdgeInsets.all(14.0),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            'Date: $date',
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w600,
                                                fontSize: 15),
                                          ),
                                          Text(
                                            '-${order['totalPoints']} pts',
                                            style: const TextStyle(
                                              color: Colors.redAccent,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      ...itemWidgets,
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
    );
  }
}
