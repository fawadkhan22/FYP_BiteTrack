// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';


// class MenuItem {
//   final String name;
//   final int points;

//   MenuItem({required this.name, required this.points});


// // converting to json format

//   Map<String, dynamic> toJson() {
//     return {
//       "name": name,
//       "points": points,
//     };
//   }
// }

// class StudentMenuDashboard extends StatefulWidget {
//   const StudentMenuDashboard({super.key});

//   @override
//   _StudentMenuDashboardState createState() => _StudentMenuDashboardState();
// }

// class _StudentMenuDashboardState extends State<StudentMenuDashboard> {
//   final List<MenuItem> menuItems = [
//     MenuItem(name: "Samosa", points: 5),
//     MenuItem(name: "Chicken Patties", points: 8),
//     MenuItem(name: "Vegetable Patties", points: 6),
//     MenuItem(name: "Egg Roll", points: 7),
//     MenuItem(name: "Mini Pizza", points: 10),
//   ];

//   final List<MenuItem> selectedItems = [];

//   // Example student ID (replace with dynamic value in a real app)
//   final String studentID = "6784fa75ca8433f2c1e85dc7";

//   void addToCart(MenuItem item) {
//     setState(() {
//       selectedItems.add(item);
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text("${item.name} added to cart!")),
//     );
//   }

//   Future<void> placeOrder() async {
//     if (selectedItems.isEmpty) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Your cart is empty!")),
//       );
//       return;
//     }

//     final totalPoints = selectedItems.fold(
//         0, (sum, item) => sum + item.points); // Calculate total points.

//     final orderData = {
//       "studentID": studentID,
//       "items": selectedItems.map((item) => item.toJson()).toList(),
//       "totalPrice": totalPoints,
//     };

//     try {
//       final response = await http.post(
//         Uri.parse("http://localhost:5000/orders"),
//         headers: {"Content-Type": "application/json"},
//         body: json.encode(orderData),
//       );

//       if (response.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("Order placed successfully!")),
//         );

//         // Clear the cart after successful order placement.
//         setState(() {
//           selectedItems.clear();
//         });
//       } else {
//         final error = json.decode(response.body);
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text("Failed to place order: ${error['message']}")),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text("Error: $e")),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Menu Dashboard"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.shopping_cart),
//             onPressed: () {
//               if (selectedItems.isEmpty) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text("Your cart is empty!")),
//                 );
//                 return;
//               }

//               // Navigate to a summary/checkout screen (optional).
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => CheckoutScreen(
//                     selectedItems: selectedItems,
//                     totalPoints: selectedItems.fold(
//                         0, (sum, item) => sum + item.points),
//                     placeOrder: placeOrder,
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: ListView.builder(
//         itemCount: menuItems.length,
//         itemBuilder: (context, index) {
//           final item = menuItems[index];
//           return Card(
//             margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
//             child: ListTile(
//               leading: const Icon(Icons.fastfood, color: Colors.orange),
//               title: Text(item.name, style: const TextStyle(fontSize: 18)),
//               subtitle: Text("${item.points} Points"),
//               trailing: ElevatedButton(
//                 onPressed: () => addToCart(item),
//                 child: const Text("Add to Cart"),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// class CheckoutScreen extends StatelessWidget {
//   final List<MenuItem> selectedItems;
//   final int totalPoints;
//   final Future<void> Function() placeOrder;

//   const CheckoutScreen({
//     Key? key,
//     required this.selectedItems,
//     required this.totalPoints,
//     required this.placeOrder,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Checkout"),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               "Your Order:",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 10),
//             Expanded(
//               child: ListView.builder(
//                 itemCount: selectedItems.length,
//                 itemBuilder: (context, index) {
//                   final item = selectedItems[index];
//                   return ListTile(
//                     title: Text(item.name),
//                     trailing: Text("${item.points} Points"),
//                   );
//                 },
//               ),
//             ),
//             const Divider(),
//             Text(
//               "Total Points: $totalPoints",
//               style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 20),
//             Center(
//               child: ElevatedButton(
//                 onPressed: () async {
//                   await placeOrder();
//                   Navigator.pop(context); // Return to the previous screen.
//                 },
//                 child: const Text("Place Order"),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MenuItem {
  final String name;
  final int points;
  final double price; // Add price field

  MenuItem({required this.name, required this.points, required this.price});

  // Converting to JSON format to include price
  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "price": price, // Include price here
      "points": points,
    };
  }
}

class StudentMenuDashboard extends StatefulWidget {
  const StudentMenuDashboard({super.key});

  @override
  _StudentMenuDashboardState createState() => _StudentMenuDashboardState();
}

class _StudentMenuDashboardState extends State<StudentMenuDashboard> {
  final List<MenuItem> menuItems = [
    MenuItem(name: "Samosa", points: 5, price: 2.50),
    MenuItem(name: "Chicken Patties", points: 8, price: 3.00),
    MenuItem(name: "Vegetable Patties", points: 6, price: 2.80),
    MenuItem(name: "Egg Roll", points: 7, price: 3.20),
    MenuItem(name: "Mini Pizza", points: 10, price: 4.50),
  ];

  final List<MenuItem> selectedItems = [];

  final String studentID = "6784fa75ca8433f2c1e85dc7";

  void addToCart(MenuItem item) {
    setState(() {
      selectedItems.add(item);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("${item.name} added to cart!")),
    );
  }

  Future<void> placeOrder() async {
    if (selectedItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Your cart is empty!")),
      );
      return;
    }

    final totalPoints = selectedItems.fold(
        0, (sum, item) => sum + item.points); // Calculate total points.
    final totalPrice = selectedItems.fold(
        0.0, (sum, item) => sum + item.price); // Calculate total price.

    final orderData = {
      "studentID": studentID,
      "items": selectedItems.map((item) => item.toJson()).toList(),
      "totalPrice": totalPrice,
      "totalPoints": totalPoints, // Add points as well
    };

    try {
      final response = await http.post(
        Uri.parse("http://localhost:5000/orders"),
        headers: {"Content-Type": "application/json"},
        body: json.encode(orderData),
      );

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Order placed successfully!")),
        );

        setState(() {
          selectedItems.clear();
        });
      } else {
        final error = json.decode(response.body);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to place order: ${error['message']}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Dashboard"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              if (selectedItems.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Your cart is empty!")),
                );
                return;
              }

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CheckoutScreen(
                    selectedItems: selectedItems,
                    totalPoints: selectedItems.fold(
                        0, (sum, item) => sum + item.points),
                    placeOrder: placeOrder,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: ListTile(
              leading: const Icon(Icons.fastfood, color: Colors.orange),
              title: Text(item.name, style: const TextStyle(fontSize: 18)),
              subtitle: Text("${item.points} Points - \$${item.price.toStringAsFixed(2)}"),
              trailing: ElevatedButton(
                onPressed: () => addToCart(item),
                child: const Text("Add to Cart"),
              ),
            ),
          );
        },
      ),
    );
  }
}

class CheckoutScreen extends StatelessWidget {
  final List<MenuItem> selectedItems;
  final int totalPoints;
  final Future<void> Function() placeOrder;

  const CheckoutScreen({
    Key? key,
    required this.selectedItems,
    required this.totalPoints,
    required this.placeOrder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final totalPrice = selectedItems.fold(0.0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Checkout"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Order:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: selectedItems.length,
                itemBuilder: (context, index) {
                  final item = selectedItems[index];
                  return ListTile(
                    title: Text(item.name),
                    trailing: Text("${item.points} Points - \$${item.price.toStringAsFixed(2)}"),
                  );
                },
              ),
            ),
            const Divider(),
            Text(
              "Total Points: $totalPoints",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              "Total Price: \$${totalPrice.toStringAsFixed(2)}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () async {
                  await placeOrder();
                  Navigator.pop(context); // Return to the previous screen.
                },
                child: const Text("Place Order"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

