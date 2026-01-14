// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class ManageInventoryPage extends StatefulWidget {
//   const ManageInventoryPage({super.key});

//   @override
//   State<ManageInventoryPage> createState() => _ManageInventoryPageState();
// }

// class _ManageInventoryPageState extends State<ManageInventoryPage> {
//   List<dynamic> foodItems = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchFoodItems();
//   }

//   Future<void> fetchFoodItems() async {
//     setState(() => isLoading = true);
//     try {
//       final response = await http.get(
//         Uri.parse('http://localhost:3000/api/food-items'),
//       );

//       if (response.statusCode == 200) {
//         setState(() {
//           foodItems = json.decode(response.body);
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load food items');
//       }
//     } catch (e) {
//       setState(() => isLoading = false);
//       print('Error fetching food items: $e');
//     }
//   }

//   Future<void> updateItem(String id, int stock, int points) async {
//     try {
//       final response = await http.patch(
//         Uri.parse('http://localhost:3000/api/food-items/$id'),
//         headers: {'Content-Type': 'application/json'},
//         body: json.encode({'stock': stock, 'points': points}),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Item updated successfully')),
//         );
//         fetchFoodItems();
//       } else {
//         throw Exception('Failed to update item');
//       }
//     } catch (e) {
//       print('Error updating item: $e');
//     }
//   }

//   Future<void> deleteItem(String id) async {
//     try {
//       final response = await http.delete(
//         Uri.parse('http://localhost:3000/api/food-items/$id'),
//       );

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Item deleted')),
//         );
//         fetchFoodItems();
//       } else {
//         throw Exception('Failed to delete item');
//       }
//     } catch (e) {
//       print('Error deleting item: $e');
//     }
//   }

//   void showEditDialog(Map item) {
//     final TextEditingController stockController =
//         TextEditingController(text: item['stock'].toString());
//     final TextEditingController pointsController =
//         TextEditingController(text: item['points'].toString());

//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text("Edit ${item['name']}"),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: stockController,
//               decoration: const InputDecoration(labelText: 'Stock'),
//               keyboardType: TextInputType.number,
//             ),
//             TextField(
//               controller: pointsController,
//               decoration: const InputDecoration(labelText: 'Points'),
//               keyboardType: TextInputType.number,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             child: const Text('Cancel'),
//             onPressed: () => Navigator.pop(context),
//           ),
//           ElevatedButton(
//             child: const Text('Update'),
//             onPressed: () {
//               final stock = int.tryParse(stockController.text) ?? item['stock'];
//               final points =
//                   int.tryParse(pointsController.text) ?? item['points'];
//               updateItem(item['_id'], stock, points);
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   void showDeleteConfirmation(String id, String name) {
//     showDialog(
//       context: context,
//       builder: (_) => AlertDialog(
//         title: Text('Delete $name?'),
//         content: const Text('This action cannot be undone.'),
//         actions: [
//           TextButton(
//             child: const Text('Cancel'),
//             onPressed: () => Navigator.pop(context),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             child: const Text('Delete'),
//             onPressed: () {
//               deleteItem(id);
//               Navigator.pop(context);
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Manage Inventory"),
//         backgroundColor: Colors.orange,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : foodItems.isEmpty
//               ? const Center(child: Text("No food items found"))
//               : RefreshIndicator(
//                   onRefresh: fetchFoodItems,
//                   child: ListView.builder(
//                     padding: const EdgeInsets.all(16),
//                     itemCount: foodItems.length,
//                     itemBuilder: (context, index) {
//                       final item = foodItems[index];
//                       return Card(
//                         margin: const EdgeInsets.symmetric(vertical: 8),
//                         child: ListTile(
//                           title: Text(item['name'] ?? 'Unnamed'),
//                           subtitle: Text(
//                               'Stock: ${item['stock']} | Points: ${item['points']}'),
//                           trailing: Row(
//                             mainAxisSize: MainAxisSize.min,
//                             children: [
//                               IconButton(
//                                 icon:
//                                     const Icon(Icons.edit, color: Colors.blue),
//                                 onPressed: () => showEditDialog(item),
//                               ),
//                               IconButton(
//                                 icon:
//                                     const Icon(Icons.delete, color: Colors.red),
//                                 onPressed: () => showDeleteConfirmation(
//                                     item['_id'], item['name']),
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
import 'package:http/http.dart' as http;
import 'dart:convert';

class ManageInventoryPage extends StatefulWidget {
  const ManageInventoryPage({super.key});

  @override
  State<ManageInventoryPage> createState() => _ManageInventoryPageState();
}

class _ManageInventoryPageState extends State<ManageInventoryPage> {
  List<dynamic> foodItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchFoodItems();
  }

  Future<void> fetchFoodItems() async {
    setState(() => isLoading = true);
    try {
      final response = await http.get(
        Uri.parse('http://localhost:3000/api/food-items'),
      );

      if (response.statusCode == 200) {
        setState(() {
          foodItems = json.decode(response.body);
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load food items');
      }
    } catch (e) {
      setState(() => isLoading = false);
      print('Error fetching food items: $e');
    }
  }

  Future<void> updateItem(String id, int stock, int points) async {
    try {
      final response = await http.patch(
        Uri.parse('http://localhost:3000/api/food-items/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'stock': stock, 'points': points}),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Item updated successfully')),
        );
        fetchFoodItems();
      } else {
        throw Exception('Failed to update item');
      }
    } catch (e) {
      print('Error updating item: $e');
    }
  }

  Future<void> deleteItem(String id) async {
    try {
      final response = await http.delete(
        Uri.parse('http://localhost:3000/api/food-items/$id'),
      );

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Item deleted')),
        );
        fetchFoodItems();
      } else {
        throw Exception('Failed to delete item');
      }
    } catch (e) {
      print('Error deleting item: $e');
    }
  }

  void showEditDialog(Map item) {
    final TextEditingController stockController =
        TextEditingController(text: item['stock'].toString());
    final TextEditingController pointsController =
        TextEditingController(text: item['points'].toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit ${item['name']}"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: stockController,
              decoration: const InputDecoration(labelText: 'Stock'),
              keyboardType: TextInputType.number,
            ),
            TextField(
              controller: pointsController,
              decoration: const InputDecoration(labelText: 'Points'),
              keyboardType: TextInputType.number,
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Update'),
            onPressed: () {
              final stock = int.tryParse(stockController.text) ?? item['stock'];
              final points =
                  int.tryParse(pointsController.text) ?? item['points'];
              updateItem(item['_id'], stock, points);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  void showDeleteConfirmation(String id, String name) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Delete $name?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            child: const Text('Cancel'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
            onPressed: () {
              deleteItem(id);
              Navigator.pop(context);
            },
          ),
        ],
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
              colors: [Colors.orange, Colors.deepOrangeAccent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: AppBar(
            title: const Text("Manage Inventory"),
            backgroundColor: Colors.transparent,
            elevation: 0,
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : foodItems.isEmpty
              ? const Center(child: Text("No food items found"))
              : RefreshIndicator(
                  onRefresh: fetchFoodItems,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: foodItems.length,
                    itemBuilder: (context, index) {
                      final item = foodItems[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: ListTile(
                          title: Text(item['name'] ?? 'Unnamed'),
                          subtitle: Text(
                              'Stock: ${item['stock']} | Points: ${item['points']}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon:
                                    const Icon(Icons.edit, color: Colors.blue),
                                onPressed: () => showEditDialog(item),
                              ),
                              IconButton(
                                icon:
                                    const Icon(Icons.delete, color: Colors.red),
                                onPressed: () => showDeleteConfirmation(
                                    item['_id'], item['name']),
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
