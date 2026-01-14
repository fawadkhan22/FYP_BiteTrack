// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../models/food_item.dart';
// import '../../providers/student_provider.dart';
// import '../../services/food_service.dart';

// class CartPage extends StatefulWidget {
//   final Map<String, int> cart;
//   final List<FoodItem> items;

//   const CartPage({super.key, required this.cart, required this.items});

//   @override
//   State<CartPage> createState() => _CartPageState();
// }

// class _CartPageState extends State<CartPage> {
//   late Map<String, int> cart;
//   bool _isPlacingOrder = false;

//   @override
//   void initState() {
//     super.initState();
//     cart = Map<String, int>.from(widget.cart);
//     print('[INIT] Cart initialized with items: $cart');
//   }

//   Future<bool> _onWillPop() async {
//     print(
//         '[NAVIGATION] Going back to previous screen with updated cart: $cart');
//     Navigator.pop(context, {'updatedCart': cart});
//     return false;
//   }

//   Future<void> _placeOrder(BuildContext context) async {
//     if (_isPlacingOrder) {
//       print('[ACTION BLOCKED] Already placing order, ignoring repeat press.');
//       return;
//     }

//     print('[ACTION] Placing order started...');
//     setState(() {
//       _isPlacingOrder = true;
//     });

//     final studentProvider =
//         Provider.of<StudentProvider>(context, listen: false);
//     final studentId = studentProvider.id;

//     print('[INFO] Student ID: $studentId');
//     print('[INFO] Current Balance: ${studentProvider.balance}');
//     print('[INFO] Cart Contents: $cart');

//     if (studentId == null || studentId.isEmpty) {
//       print('[ERROR] Student ID is missing');
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("❌ Student ID is missing.")),
//         );
//         setState(() {
//           _isPlacingOrder = false;
//         });
//       }
//       return;
//     }

//     if (cart.isEmpty) {
//       print('[ERROR] Cart is empty');
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text("❌ Cart is empty.")),
//         );
//         setState(() {
//           _isPlacingOrder = false;
//         });
//       }
//       return;
//     }

//     final orderItems = cart.entries
//         .map((e) => {'foodItemId': e.key, 'quantity': e.value})
//         .toList();

//     print('[ORDER] Payload being sent: $orderItems');

//     try {
//       final response = await FoodService().placeOrder(studentId, orderItems);

//       print('[RESPONSE] Raw backend response: $response');

//       if (!mounted) {
//         print('[WARNING] Widget not mounted after response.');
//         setState(() {
//           _isPlacingOrder = false;
//         });
//         return;
//       }

//       if (response != null && response['success'] == true) {
//         print('[SUCCESS] Order placed successfully.');

//         final newBalance = response['newBalance'];
//         if (newBalance != null && newBalance is num) {
//           print('[INFO] Updating student balance to: $newBalance');
//           studentProvider.updateBalance(newBalance.toDouble());
//         } else {
//           print('[WARNING] newBalance missing or invalid in response');
//         }

//         cart.clear();
//         print('[INFO] Cart cleared.');

//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('✅ Order placed successfully!'),
//             duration: Duration(seconds: 2),
//           ),
//         );

//         print(
//             '[NAVIGATION] Logging out student and returning to login selection...');
//         await Future.delayed(const Duration(seconds: 1));
//         studentProvider.logout();

//         if (!mounted) return;

//         Navigator.pushNamedAndRemoveUntil(
//           context,
//           '/login-selection',
//           (Route<dynamic> route) => false,
//         );
//       } else {
//         final msg = response?['message'] ?? 'Unknown error';
//         print('[FAILURE] Order failed: $msg');
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('❌ Order failed: $msg')),
//         );
//       }
//     } catch (e) {
//       print('[EXCEPTION] $e');
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('❌ Error placing order: $e')),
//         );
//       }
//     } finally {
//       if (mounted) {
//         print('[FINAL] Order process complete. UI unlock.');
//         setState(() {
//           _isPlacingOrder = false;
//         });
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final studentProvider = Provider.of<StudentProvider>(context);
//     final cartItems =
//         widget.items.where((item) => cart.containsKey(item.id)).toList();
//     final totalPoints = cartItems.fold<int>(
//       0,
//       (sum, item) => sum + (item.points * cart[item.id]!),
//     );

//     int cartItemCount = cart.values.fold(0, (sum, q) => sum + q);

//     return WillPopScope(
//       onWillPop: _onWillPop,
//       child: Scaffold(
//         appBar: AppBar(
//           title: const Text('Order Summary'),
//           backgroundColor: Colors.cyan[200],
//           actions: [
//             Stack(
//               alignment: Alignment.topRight,
//               children: [
//                 const IconButton(
//                   icon: Icon(Icons.shopping_cart),
//                   onPressed: null,
//                 ),
//                 if (cart.isNotEmpty)
//                   Positioned(
//                     right: 8,
//                     top: 8,
//                     child: Container(
//                       padding: const EdgeInsets.all(2),
//                       decoration: BoxDecoration(
//                         color: Colors.red,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       constraints: const BoxConstraints(
//                         minWidth: 16,
//                         minHeight: 16,
//                       ),
//                       child: Text(
//                         '$cartItemCount',
//                         style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 10,
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ],
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: cart.isEmpty
//               ? const Center(child: Text("🛒 Your cart is empty."))
//               : Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("🧒 Student: ${studentProvider.name}",
//                         style: const TextStyle(fontSize: 18)),
//                     const SizedBox(height: 5),
//                     Text(
//                         "💳 Balance: \$${studentProvider.balance.toStringAsFixed(2)}"),
//                     const Divider(),
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: cartItems.length,
//                         itemBuilder: (context, index) {
//                           final item = cartItems[index];
//                           final quantity = cart[item.id]!;
//                           return ListTile(
//                             title: Text(item.name),
//                             subtitle: Text("Quantity: $quantity"),
//                             trailing: Text("Points: ${item.points * quantity}"),
//                           );
//                         },
//                       ),
//                     ),
//                     const Divider(),
//                     Text("🧾 Total Points: $totalPoints",
//                         style: const TextStyle(fontSize: 20)),
//                     const SizedBox(height: 10),
//                     SizedBox(
//                       width: double.infinity,
//                       child: ElevatedButton.icon(
//                         icon: _isPlacingOrder
//                             ? const SizedBox(
//                                 width: 20,
//                                 height: 20,
//                                 child: CircularProgressIndicator(
//                                   color: Colors.white,
//                                   strokeWidth: 2,
//                                 ),
//                               )
//                             : const Icon(Icons.check),
//                         label: Text(_isPlacingOrder
//                             ? "Processing..."
//                             : "Confirm Order"),
//                         onPressed:
//                             _isPlacingOrder ? null : () => _placeOrder(context),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.cyan[200],
//                           padding: const EdgeInsets.symmetric(vertical: 15),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/food_item.dart';
import '../../providers/student_provider.dart';
import '../../services/food_service.dart';

class CartPage extends StatefulWidget {
  final Map<String, int> cart;
  final List<FoodItem> items;

  const CartPage({super.key, required this.cart, required this.items});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  late Map<String, int> cart;
  bool _isPlacingOrder = false;

  @override
  void initState() {
    super.initState();
    cart = Map<String, int>.from(widget.cart);
    print('[INIT] Cart initialized with items: $cart');
  }

  Future<bool> _onWillPop() async {
    print(
        '[NAVIGATION] Going back to previous screen with updated cart: $cart');
    Navigator.pop(context, {'updatedCart': cart});
    return false;
  }

  Future<void> _placeOrder(BuildContext context) async {
    if (_isPlacingOrder) {
      print('[ACTION BLOCKED] Already placing order, ignoring repeat press.');
      return;
    }

    print('[ACTION] Placing order started...');
    setState(() {
      _isPlacingOrder = true;
    });

    final studentProvider =
        Provider.of<StudentProvider>(context, listen: false);
    final studentId = studentProvider.id;

    print('[INFO] Student ID: $studentId');
    print('[INFO] Current Balance: ${studentProvider.balance}');
    print('[INFO] Cart Contents: $cart');

    if (studentId == null || studentId.isEmpty) {
      print('[ERROR] Student ID is missing');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Student ID is missing.")),
        );
        setState(() {
          _isPlacingOrder = false;
        });
      }
      return;
    }

    if (cart.isEmpty) {
      print('[ERROR] Cart is empty');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("❌ Cart is empty.")),
        );
        setState(() {
          _isPlacingOrder = false;
        });
      }
      return;
    }

    final orderItems = cart.entries
        .map((e) => {'foodItemId': e.key, 'quantity': e.value})
        .toList();

    print('[ORDER] Payload being sent: $orderItems');

    try {
      final response = await FoodService().placeOrder(studentId, orderItems);

      print('[RESPONSE] Raw backend response: $response');

      if (!mounted) {
        print('[WARNING] Widget not mounted after response.');
        setState(() {
          _isPlacingOrder = false;
        });
        return;
      }

      if (response != null && response['success'] == true) {
        print('[SUCCESS] Order placed successfully.');

        final newBalance = response['newBalance'];
        if (newBalance != null && newBalance is num) {
          print('[INFO] Updating student balance to: $newBalance');
          studentProvider.updateBalance(newBalance.toDouble());
        } else {
          print('[WARNING] newBalance missing or invalid in response');
        }

        cart.clear();
        print('[INFO] Cart cleared.');

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Order placed successfully!'),
            duration: Duration(seconds: 2),
          ),
        );

        print(
            '[NAVIGATION] Logging out student and returning to login selection...');
        await Future.delayed(const Duration(seconds: 1));
        studentProvider.logout();

        if (!mounted) return;

        Navigator.pushNamedAndRemoveUntil(
          context,
          '/login-selection',
          (Route<dynamic> route) => false,
        );
      } else {
        final msg = response?['message'] ?? 'Unknown error';
        print('[FAILURE] Order failed: $msg');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Order failed: $msg')),
        );
      }
    } catch (e) {
      print('[EXCEPTION] $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Error placing order: $e')),
        );
      }
    } finally {
      if (mounted) {
        print('[FINAL] Order process complete. UI unlock.');
        setState(() {
          _isPlacingOrder = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final studentProvider = Provider.of<StudentProvider>(context);
    final cartItems =
        widget.items.where((item) => cart.containsKey(item.id)).toList();
    final totalPoints = cartItems.fold<int>(
      0,
      (sum, item) => sum + (item.points * cart[item.id]!),
    );

    int cartItemCount = cart.values.fold(0, (sum, q) => sum + q);

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Order Summary'),
          backgroundColor: Colors.cyan[200],
          actions: [
            Stack(
              alignment: Alignment.topRight,
              children: [
                const IconButton(
                  icon: Icon(Icons.shopping_cart),
                  onPressed: null,
                ),
                if (cart.isNotEmpty)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: const BoxConstraints(
                        minWidth: 16,
                        minHeight: 16,
                      ),
                      child: Text(
                        '$cartItemCount',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: cart.isEmpty
              ? const Center(child: Text("🛒 Your cart is empty."))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.person_outline,
                            size: 22, color: Colors.cyan),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Student: ${studentProvider.name}",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.w600),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.account_balance_wallet_outlined,
                            size: 22, color: Colors.cyan),
                        const SizedBox(width: 8),
                        Text(
                          "Balance: \ ${studentProvider.balance.toStringAsFixed(2)}",
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                    const Divider(height: 32),
                    Expanded(
                      child: ListView.builder(
                        itemCount: cartItems.length,
                        itemBuilder: (context, index) {
                          final item = cartItems[index];
                          final quantity = cart[item.id]!;
                          return ListTile(
                            title: Text(item.name),
                            subtitle: Text("Quantity: $quantity"),
                            trailing: Text("Points: ${item.points * quantity}"),
                          );
                        },
                      ),
                    ),
                    const Divider(),
                    Text(
                      "Total Points: $totalPoints",
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: _isPlacingOrder
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.check),
                        label: Text(_isPlacingOrder
                            ? "Processing..."
                            : "Confirm Order"),
                        onPressed:
                            _isPlacingOrder ? null : () => _placeOrder(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.cyan[200],
                          padding: const EdgeInsets.symmetric(vertical: 15),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
