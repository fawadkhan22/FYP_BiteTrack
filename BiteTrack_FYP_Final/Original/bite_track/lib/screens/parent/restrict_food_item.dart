// import 'package:flutter/material.dart';
// import '../../models/food_item.dart';
// import '../../services/food_service.dart';

// class RestrictFoodItemPage extends StatefulWidget {
//   const RestrictFoodItemPage({Key? key}) : super(key: key);

//   @override
//   State<RestrictFoodItemPage> createState() => _RestrictFoodItemPageState();
// }

// class _RestrictFoodItemPageState extends State<RestrictFoodItemPage> {
//   List<FoodItem> foodItems = [];
//   Set<String> selectedItemIds = {};
//   bool loading = true;
//   String? errorMessage;

//   String? studentId;
//   String? parentId;
//   String? studentName;
//   double? balance;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final args = ModalRoute.of(context)?.settings.arguments;
//     if (args != null && args is Map<String, dynamic>) {
//       studentId = args['studentId'];
//       parentId = args['parentId'];
//       studentName = args['name'];
//       balance = (args['balance'] ?? 0).toDouble();
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       _loadFoodItems();
//     });
//   }

//   Future<void> _loadFoodItems() async {
//     if (parentId == null || studentId == null) return;

//     setState(() {
//       loading = true;
//       errorMessage = null;
//     });

//     try {
//       final items =
//           await FoodService().fetchUnrestrictedFoodItems(parentId!, studentId!);
//       setState(() {
//         foodItems = items;
//         loading = false;
//       });
//     } catch (e) {
//       setState(() {
//         errorMessage = 'Failed to load food items: $e';
//         loading = false;
//       });
//     }
//   }

//   Future<void> _restrictSelectedItems() async {
//     if (parentId == null || studentId == null || selectedItemIds.isEmpty)
//       return;

//     try {
//       await FoodService().restrictMultipleItems(
//         parentId: parentId!,
//         studentId: studentId!,
//         foodItemIds: selectedItemIds.toList(),
//       );

//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('Items restricted successfully!')),
//       );

//       setState(() {
//         selectedItemIds.clear();
//       });

//       _loadFoodItems(); // Refresh list after restriction
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to restrict items: $e')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF6F8FA),
//       appBar: AppBar(
//         backgroundColor: Colors.green,
//         title: const Text(
//           'Restrict Food Items',
//         ),
//         centerTitle: true,
//         elevation: 2,
//       ),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : errorMessage != null
//               ? Center(
//                   child: Text(errorMessage!,
//                       style: const TextStyle(color: Colors.red)),
//                 )
//               : Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     if (studentName != null)
//                       Padding(
//                         padding:
//                             const EdgeInsets.only(top: 20, left: 20, right: 20),
//                         child: Text(
//                           'Managing restrictions for $studentName',
//                           style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.black87,
//                           ),
//                         ),
//                       ),
//                     const SizedBox(height: 10),
//                     Expanded(
//                       child: foodItems.isEmpty
//                           ? const Center(
//                               child: Text(
//                                 'No food items available to restrict.',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                             )
//                           : ListView.builder(
//                               padding:
//                                   const EdgeInsets.symmetric(horizontal: 16),
//                               itemCount: foodItems.length,
//                               itemBuilder: (context, index) {
//                                 final item = foodItems[index];
//                                 final selected =
//                                     selectedItemIds.contains(item.id);
//                                 return Card(
//                                   margin: const EdgeInsets.only(bottom: 12),
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(12),
//                                   ),
//                                   elevation: 2,
//                                   child: ListTile(
//                                     leading: const Icon(Icons.fastfood,
//                                         color: Colors.orange),
//                                     title: Text(
//                                       item.name,
//                                       style: const TextStyle(
//                                           fontWeight: FontWeight.w600),
//                                     ),
//                                     subtitle: Text(
//                                         'Points: ${item.points} | Stock: ${item.stock}'),
//                                     trailing: Checkbox(
//                                       value: selected,
//                                       activeColor: Colors.red,
//                                       onChanged: (bool? value) {
//                                         setState(() {
//                                           if (value == true) {
//                                             selectedItemIds.add(item.id);
//                                           } else {
//                                             selectedItemIds.remove(item.id);
//                                           }
//                                         });
//                                       },
//                                     ),
//                                   ),
//                                 );
//                               },
//                             ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                       child: TextButton.icon(
//                         onPressed: () async {
//                           if (parentId != null && studentId != null) {
//                             await Navigator.pushNamed(
//                               context,
//                               '/unrestrict-food',
//                               arguments: {
//                                 'parentId': parentId,
//                                 'studentId': studentId,
//                                 'name': studentName,
//                               },
//                             );
//                             _loadFoodItems();
//                           }
//                         },
//                         icon: const Icon(Icons.refresh, color: Colors.blue),
//                         label: const Text(
//                           'View & Unrestrict Items',
//                           style: TextStyle(
//                             fontSize: 16,
//                             color: Colors.blue,
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                   ],
//                 ),
//       bottomNavigationBar: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: ElevatedButton.icon(
//           onPressed: selectedItemIds.isEmpty ? null : _restrictSelectedItems,
//           icon: const Icon(Icons.block),
//           label: const Text('Restrict Selected Items'),
//           style: ElevatedButton.styleFrom(
//             backgroundColor:
//                 selectedItemIds.isEmpty ? Colors.grey : Colors.red.shade700,
//             foregroundColor: Colors.white,
//             padding: const EdgeInsets.symmetric(vertical: 16),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(12),
//             ),
//             textStyle: const TextStyle(
//               fontSize: 16,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../../models/food_item.dart';
import '../../services/food_service.dart';

class RestrictFoodItemPage extends StatefulWidget {
  const RestrictFoodItemPage({Key? key}) : super(key: key);

  @override
  State<RestrictFoodItemPage> createState() => _RestrictFoodItemPageState();
}

class _RestrictFoodItemPageState extends State<RestrictFoodItemPage> {
  List<FoodItem> foodItems = [];
  Set<String> selectedItemIds = {};
  bool loading = true;
  String? errorMessage;

  String? studentId;
  String? parentId;
  String? studentName;
  double? balance;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Map<String, dynamic>) {
      studentId = args['studentId'];
      parentId = args['parentId'];
      studentName = args['name'];
      balance = (args['balance'] ?? 0).toDouble();
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadFoodItems();
    });
  }

  Future<void> _loadFoodItems() async {
    if (parentId == null || studentId == null) return;

    setState(() {
      loading = true;
      errorMessage = null;
    });

    try {
      final items =
          await FoodService().fetchUnrestrictedFoodItems(parentId!, studentId!);
      setState(() {
        foodItems = items;
        loading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load food items: $e';
        loading = false;
      });
    }
  }

  Future<void> _restrictSelectedItems() async {
    if (parentId == null || studentId == null || selectedItemIds.isEmpty)
      return;

    try {
      await FoodService().restrictMultipleItems(
        parentId: parentId!,
        studentId: studentId!,
        foodItemIds: selectedItemIds.toList(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Items restricted successfully!')),
      );

      setState(() {
        selectedItemIds.clear();
      });

      _loadFoodItems(); // Refresh
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to restrict items: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FA),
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
        title: const Text('Restrict Food Items'),
        centerTitle: true,
        elevation: 2,
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      errorMessage!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (studentName != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                        child: Text(
                          'Managing restrictions for $studentName',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    Expanded(
                      child: foodItems.isEmpty
                          ? const Center(
                              child: Text(
                                'No available food items to restrict.',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: foodItems.length,
                              itemBuilder: (context, index) {
                                final item = foodItems[index];
                                final selected =
                                    selectedItemIds.contains(item.id);
                                return Card(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  margin: const EdgeInsets.only(bottom: 12),
                                  elevation: 3,
                                  child: ListTile(
                                    leading: const Icon(Icons.fastfood,
                                        color: Colors.orange),
                                    title: Text(
                                      item.name,
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w600),
                                    ),
                                    subtitle: Text(
                                        'Points: ${item.points} | Stock: ${item.stock}'),
                                    trailing: Checkbox(
                                      value: selected,
                                      activeColor: Colors.red,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          value == true
                                              ? selectedItemIds.add(item.id)
                                              : selectedItemIds.remove(item.id);
                                        });
                                      },
                                    ),
                                  ),
                                );
                              },
                            ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 10),
                      child: TextButton.icon(
                        onPressed: () async {
                          if (parentId != null && studentId != null) {
                            await Navigator.pushNamed(
                              context,
                              '/unrestrict-food',
                              arguments: {
                                'parentId': parentId,
                                'studentId': studentId,
                                'name': studentName,
                              },
                            );
                            _loadFoodItems();
                          }
                        },
                        icon: const Icon(Icons.remove_circle_outline,
                            color: Colors.blue),
                        label: const Text(
                          'View & Unrestrict Items',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blue,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: selectedItemIds.isEmpty ? null : _restrictSelectedItems,
          icon: const Icon(Icons.block),
          label: const Text('Restrict Selected Items'),
          style: ElevatedButton.styleFrom(
            backgroundColor:
                selectedItemIds.isEmpty ? Colors.grey : Colors.red.shade700,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
