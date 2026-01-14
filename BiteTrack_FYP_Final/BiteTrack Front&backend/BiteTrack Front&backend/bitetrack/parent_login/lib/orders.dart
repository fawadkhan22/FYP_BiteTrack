
// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;

// // Define Order Model to only include totalPrice
// class Order {
//   final double totalPrice;

//   Order({required this.totalPrice});

//   factory Order.fromJson(Map<String, dynamic> json) {
//     return Order(
//       totalPrice: json['totalPrice'] != null ? (json['totalPrice'] as num).toDouble() : 0.0,
//     );
//   }
// }

// // API Service to Fetch Orders
// class OrderService {
//   static const String apiUrl = 'http://localhost:5000/orders'; // Replace with your backend URL

//   Future<List<Order>> fetchOrders() async {
//     final response = await http.get(Uri.parse(apiUrl));

//     if (response.statusCode == 200) {
//       List<dynamic> data = json.decode(response.body);
//       return data.map((order) => Order.fromJson(order)).toList();
//     } else {
//       throw Exception('Failed to load orders');
//     }
//   }
// }

// class Orders extends StatefulWidget {
//   @override
//   _OrdersState createState() => _OrdersState();
// }

// class _OrdersState extends State<Orders> {
//   late Future<List<Order>> orders;

//   @override
//   void initState() {
//     super.initState();
//     orders = OrderService().fetchOrders(); // Fetch orders when the page loads
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Order Summary'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context); // Go back to the previous page
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: FutureBuilder<List<Order>>(
//           future: orders, // The fetched orders
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator()); // Loading state
//             } else if (snapshot.hasError) {
//               return Center(child: Text('Error: ${snapshot.error}')); // Error state
//             } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//               return const Center(child: Text('No orders found.'));
//             }

//             final orders = snapshot.data!;

//             return ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 final order = orders[index];
//                 return Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: ListTile(
//                     title: Text('Order #${index + 1}'),
//                     subtitle: Text('Total Price: \$${order.totalPrice.toString()}'),
//                     trailing: const Icon(Icons.check_circle, color: Colors.green),
//                     onTap: () {
//                       // Logic when tapping the order tile (e.g., view order details)
//                     },
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'dart:convert';
// import 'package:http/http.dart' as http;

// // Define Order Model to include items along with totalPrice
// class Order {
//   final double totalPrice;
//   final List<Item> items; // List of items in the order

//   Order({required this.totalPrice, required this.items});

//   factory Order.fromJson(Map<String, dynamic> json) {
//     var list = json['items'] as List?; // Handle potential null for items
//     List<Item> itemList = list != null
//         ? list.map((i) => Item.fromJson(i)).toList()
//         : []; // Use empty list if items are null

//     return Order(
//       totalPrice: json['totalPrice'] != null
//           ? (json['totalPrice'] as num).toDouble()
//           : 0.0, // Default to 0.0 if totalPrice is null
//       items: itemList,
//     );
//   }
// }

// // Item Model for individual items in the order
// class Item {
//   final String name;
//   final double price;
//   final int quantity;

//   Item({required this.name, required this.price, required this.quantity});

//   factory Item.fromJson(Map<String, dynamic> json) {
//     return Item(
//       name: json['name'] ?? '',  // Default to empty string if name is null
//       price: json['price'] != null ? (json['price'] as num).toDouble() : 0.0,  // Default to 0.0 if price is null
//       quantity: json['quantity'] != null ? json['quantity'] as int : 0,  // Default to 0 if quantity is null
//     );
//   }
// }

// // API Service to Fetch Orders
// class OrderService {
//   static const String apiUrl = 'http://localhost:5000/orders'; // Replace with your backend URL

//   Future<List<Order>> fetchOrders() async {
//     final response = await http.get(Uri.parse(apiUrl));

//     if (response.statusCode == 200) {
//       List<dynamic> data = json.decode(response.body);
//       return data.map((order) => Order.fromJson(order)).toList();
//     } else {
//       throw Exception('Failed to load orders');
//     }
//   }
// }

// class Orders extends StatefulWidget {
//   @override
//   _OrdersState createState() => _OrdersState();
// }

// class _OrdersState extends State<Orders> {
//   late Future<List<Order>> orders;

//   @override
//   void initState() {
//     super.initState();
//     orders = OrderService().fetchOrders(); // Fetch orders when the page loads
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Order Summary'),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () {
//             Navigator.pop(context); // Go back to the previous page
//           },
//         ),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: FutureBuilder<List<Order>>(
//           future: orders, // The fetched orders
//           builder: (context, snapshot) {
//             if (snapshot.connectionState == ConnectionState.waiting) {
//               return const Center(child: CircularProgressIndicator()); // Loading state
//             } else if (snapshot.hasError) {
//               return Center(child: Text('Error: ${snapshot.error}')); // Error state
//             } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//               return const Center(child: Text('No orders found.'));
//             }

//             final orders = snapshot.data!;

//             return ListView.builder(
//               itemCount: orders.length,
//               itemBuilder: (context, index) {
//                 final order = orders[index];
//                 return Card(
//                   elevation: 3,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: ListTile(
//                     title: Text('Order #${index + 1}'),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Display all items and their prices
//                         ...order.items.map((item) {
//                           return Text(
//                             '${item.name} - \$${item.price} x${item.quantity}',
//                             style: const TextStyle(fontSize: 14),
//                           );
//                         }).toList(),
//                         const SizedBox(height: 8),
//                         Text(
//                           'Total Price: \$${order.totalPrice.toString()}',
//                           style: const TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                       ],
//                     ),
//                     trailing: const Icon(Icons.check_circle, color: Colors.green),
//                     onTap: () {
//                       // Logic when tapping the order tile (e.g., view order details)
//                     },
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

// Define Order Model to include items along with totalPrice
class Order {
  final double totalPrice;
  final List<Item> items; // List of items in the order

  Order({required this.totalPrice, required this.items});

  factory Order.fromJson(Map<String, dynamic> json) {
    var list = json['items'] as List?; // Handle potential null for items
    List<Item> itemList = list != null
        ? list.map((i) => Item.fromJson(i)).toList()
        : []; // Use empty list if items are null

    return Order(
      totalPrice: json['totalPrice'] != null
          ? (json['totalPrice'] as num).toDouble()
          : 0.0, // Default to 0.0 if totalPrice is null
      items: itemList,
    );
  }
}

// Item Model for individual items in the order
class Item {
  final String name;
  final double price;


  Item({required this.name, required this.price});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      name: json['name'] ?? '',  // Default to empty string if name is null
      price: json['price'] != null ? (json['price'] as num).toDouble() : 0.0,  // Default to 0.0 if price is null
    );
  }
}

// API Service to Fetch Orders
class OrderService {
  static const String apiUrl = 'http://localhost:5000/orders'; // Replace with your backend URL

  Future<List<Order>> fetchOrders() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      List<dynamic> data = json.decode(response.body);
      return data.map((order) => Order.fromJson(order)).toList();
    } else {
      throw Exception('Failed to load orders');
    }
  }
}

class Orders extends StatefulWidget {
  @override
  _OrdersState createState() => _OrdersState();
}

class _OrdersState extends State<Orders> {
  late Future<List<Order>> orders;

  @override
  void initState() {
    super.initState();
    orders = OrderService().fetchOrders(); // Fetch orders when the page loads
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Summary'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context); // Go back to the previous page
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder<List<Order>>(
          future: orders, // The fetched orders
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator()); // Loading state
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}')); // Error state
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text('No orders found.'));
            }

            final orders = snapshot.data!;

            return ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    title: Text('Order #${index + 1}'),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Display all items and their prices
                        ...order.items.map((item) {
                          return Text(
                            '${item.name} - \$${item.price}',
                            style: const TextStyle(fontSize: 14),
                          );
                        }).toList(),
                        const SizedBox(height: 8),
                        Text(
                          'Total Price: \$${order.totalPrice.toString()}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    trailing: const Icon(Icons.check_circle, color: Colors.green),
                    onTap: () {
                      // Logic when tapping the order tile (e.g., view order details)
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}


