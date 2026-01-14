// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import '../../models/food_item.dart';
// import '../../providers/student_provider.dart';
// import '../../services/food_service.dart';
// import 'cart_page.dart';
// import 'order_history_page.dart';

// class StudentDashboard extends StatefulWidget {
//   const StudentDashboard({Key? key}) : super(key: key);

//   @override
//   _StudentDashboardState createState() => _StudentDashboardState();
// }

// class _StudentDashboardState extends State<StudentDashboard> {
//   List<FoodItem> items = [];
//   Map<String, int> cart = {};
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     print("🚀 initState called — Starting to load food items...");
//     _loadItems();
//   }

//   Future<void> _loadItems() async {
//     final student = Provider.of<StudentProvider>(context, listen: false);
//     final parentId = student.parentId;
//     final studentId = student.id;

//     if (parentId == null || studentId == null) {
//       setState(() {
//         loading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('❌ Missing parentId or studentId')),
//       );
//       return;
//     }

//     try {
//       print("📦 Fetching unrestricted food items from backend...");
//       final fetchedItems =
//           await FoodService().fetchUnrestrictedFoodItems(parentId, studentId);
//       setState(() {
//         items = fetchedItems;
//         loading = false;
//       });
//       print("✅ Food items loaded: ${items.map((e) => e.name).toList()}");
//     } catch (e) {
//       print("❌ Error while loading food items: $e");
//       setState(() {
//         loading = false;
//       });
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('❌ Failed to load items: $e')),
//       );
//     }
//   }

//   void _addToCart(String id) {
//     final student = Provider.of<StudentProvider>(context, listen: false);
//     final selectedItem = items.firstWhere((item) => item.id == id);

//     double currentTotal = 0;
//     cart.forEach((itemId, quantity) {
//       final item = items.firstWhere((i) => i.id == itemId);
//       currentTotal += item.points * quantity;
//     });

//     double newTotal = currentTotal + selectedItem.points;

//     if (newTotal <= student.balance) {
//       setState(() {
//         cart[id] = (cart[id] ?? 0) + 1;
//       });

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('✅ ${selectedItem.name} added to cart (x${cart[id]})'),
//           duration: const Duration(seconds: 2),
//           behavior: SnackBarBehavior.floating,
//           backgroundColor: Colors.green.shade700,
//         ),
//       );
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('❌ Not enough balance to add ${selectedItem.name}'),
//           duration: const Duration(seconds: 2),
//           behavior: SnackBarBehavior.floating,
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   void _removeFromCart(String id) {
//     if (cart.containsKey(id)) {
//       setState(() {
//         if (cart[id]! > 1) {
//           cart[id] = cart[id]! - 1;
//         } else {
//           cart.remove(id);
//         }
//       });

//       final item = items.firstWhere((i) => i.id == id);

//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('🗑️ Removed one ${item.name} from cart'),
//           duration: const Duration(seconds: 2),
//           behavior: SnackBarBehavior.floating,
//           backgroundColor: Colors.orange,
//         ),
//       );
//     }
//   }

//   int _getCartItemCount() {
//     final total = cart.values.fold(0, (sum, quantity) => sum + quantity);
//     return total;
//   }

//   Future<void> _goToCartPage() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => CartPage(cart: cart, items: items),
//       ),
//     );

//     if (result != null && result is Map<String, dynamic>) {
//       if (result['updatedCart'] != null) {
//         setState(() {
//           cart = Map<String, int>.from(result['updatedCart']);
//         });
//       }

//       if (result['orderPlaced'] == true) {
//         setState(() {
//           cart.clear();
//         });
//         Navigator.pushNamedAndRemoveUntil(
//             context, '/login-selection', (route) => false);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final student = Provider.of<StudentProvider>(context);

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Student Dashboard'),
//         backgroundColor: Colors.cyan[200],
//         actions: [
//           IconButton(
//             icon: Stack(
//               children: [
//                 const Icon(Icons.shopping_cart),
//                 if (_getCartItemCount() > 0)
//                   Positioned(
//                     right: 0,
//                     child: CircleAvatar(
//                       radius: 8,
//                       backgroundColor: Colors.red,
//                       child: Text(
//                         _getCartItemCount().toString(),
//                         style:
//                             const TextStyle(fontSize: 12, color: Colors.white),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//             onPressed: _goToCartPage,
//           ),
//           IconButton(
//             icon: const Icon(Icons.history),
//             onPressed: () {
//               Navigator.push(context,
//                   MaterialPageRoute(builder: (_) => const OrderHistoryPage()));
//             },
//           ),
//         ],
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : items.isEmpty
//               ? const Center(child: Text('No food items available.'))
//               : Container(
//                   color: const Color(0xFFF7F8FF), // light background
//                   child: ListView.builder(
//                     padding:
//                         const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//                     itemCount: items.length + 1, // +1 for welcome container
//                     itemBuilder: (context, index) {
//                       if (index == 0) {
//                         // Welcome container as first item
//                         return Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 12),
//                           child: Center(
//                             child: SizedBox(
//                               width: MediaQuery.of(context).size.width * 0.95,
//                               child: Card(
//                                 color: const Color(0xFF3667D1),
//                                 elevation: 3,
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 child: Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                       vertical: 20, horizontal: 24),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Text(
//                                         'Welcome, ${student.name}',
//                                         style: const TextStyle(
//                                           fontSize: 30,
//                                           fontWeight: FontWeight.w200,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                       const SizedBox(height: 6),
//                                       Text(
//                                         'Balance: ${student.balance.toStringAsFixed(2)} points',
//                                         style: const TextStyle(
//                                           fontSize: 18,
//                                           color: Colors.white,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         );
//                       }

//                       final item = items[index - 1];
//                       final quantity = cart[item.id] ?? 0;

//                       return Card(
//                         color: Colors.white,
//                         elevation: 3,
//                         margin: const EdgeInsets.symmetric(vertical: 8),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.symmetric(
//                               vertical: 10, horizontal: 16),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text(
//                                     item.name,
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     '${item.points} points',
//                                     style:
//                                         TextStyle(color: Colors.grey.shade700),
//                                   ),
//                                 ],
//                               ),
//                               Row(
//                                 children: [
//                                   IconButton(
//                                     icon: const Icon(Icons.remove),
//                                     onPressed: quantity > 0
//                                         ? () => _removeFromCart(item.id)
//                                         : null,
//                                   ),
//                                   Text(
//                                     quantity.toString(),
//                                     style: const TextStyle(fontSize: 16),
//                                   ),
//                                   IconButton(
//                                     icon: const Icon(Icons.add),
//                                     onPressed: () => _addToCart(item.id),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/food_item.dart';
import '../../providers/student_provider.dart';
import '../../services/food_service.dart';
import 'cart_page.dart';
import 'order_history_page.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({Key? key}) : super(key: key);

  @override
  _StudentDashboardState createState() => _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  List<FoodItem> items = [];
  Map<String, int> cart = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  Future<void> _loadItems() async {
    final student = Provider.of<StudentProvider>(context, listen: false);
    final parentId = student.parentId;
    final studentId = student.id;

    if (parentId == null || studentId == null) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❌ Missing parentId or studentId')),
      );
      return;
    }

    try {
      final fetchedItems =
          await FoodService().fetchUnrestrictedFoodItems(parentId, studentId);
      setState(() {
        items = fetchedItems;
        loading = false;
      });
    } catch (e) {
      setState(() => loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('❌ Failed to load items: $e')),
      );
    }
  }

  void _addToCart(String id) {
    final student = Provider.of<StudentProvider>(context, listen: false);
    final selectedItem = items.firstWhere((item) => item.id == id);

    double currentTotal = 0;
    cart.forEach((itemId, quantity) {
      final item = items.firstWhere((i) => i.id == itemId);
      currentTotal += item.points * quantity;
    });

    double newTotal = currentTotal + selectedItem.points;

    if (newTotal <= student.balance) {
      setState(() {
        cart[id] = (cart[id] ?? 0) + 1;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('✅ ${selectedItem.name} added to cart (x${cart[id]})'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('❌ Not enough balance to add ${selectedItem.name}'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _removeFromCart(String id) {
    if (cart.containsKey(id)) {
      setState(() {
        if (cart[id]! > 1) {
          cart[id] = cart[id]! - 1;
        } else {
          cart.remove(id);
        }
      });

      final item = items.firstWhere((i) => i.id == id);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('🗑️ Removed one ${item.name} from cart'),
          duration: const Duration(seconds: 1),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  int _getCartItemCount() {
    return cart.values.fold(0, (sum, quantity) => sum + quantity);
  }

  Future<void> _goToCartPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(cart: cart, items: items),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      if (result['updatedCart'] != null) {
        setState(() {
          cart = Map<String, int>.from(result['updatedCart']);
        });
      }

      if (result['orderPlaced'] == true) {
        setState(() {
          cart.clear();
        });
        Navigator.pushNamedAndRemoveUntil(
            context, '/login-selection', (route) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final student = Provider.of<StudentProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        backgroundColor: Colors.cyan[200],
        actions: [
          IconButton(
            icon: Stack(
              children: [
                const Icon(Icons.shopping_cart),
                if (_getCartItemCount() > 0)
                  Positioned(
                    right: 0,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: Colors.red,
                      child: Text(
                        _getCartItemCount().toString(),
                        style:
                            const TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
            onPressed: _goToCartPage,
          ),
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const OrderHistoryPage()),
              );
            },
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : items.isEmpty
              ? const Center(child: Text('No food items available.'))
              : Container(
                  color: const Color(0xFFF7F8FF),
                  child: ListView.builder(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: items.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.95,
                              child: Card(
                                color: const Color(0xFF3667D1),
                                elevation: 3,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 20, horizontal: 24),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Welcome, ${student.name}',
                                        style: const TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.w200,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        'Balance: ${student.balance.toStringAsFixed(2)} points',
                                        style: const TextStyle(
                                          fontSize: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      }

                      final item = items[index - 1];
                      final quantity = cart[item.id] ?? 0;

                      return Card(
                        elevation: 3,
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.name,
                                    style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.points} points',
                                    style:
                                        TextStyle(color: Colors.grey.shade700),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove),
                                    onPressed: quantity > 0
                                        ? () => _removeFromCart(item.id)
                                        : null,
                                  ),
                                  Text(
                                    quantity.toString(),
                                    style: const TextStyle(fontSize: 16),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add),
                                    onPressed: () => _addToCart(item.id),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
