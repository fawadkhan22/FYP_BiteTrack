import 'package:flutter/material.dart';
import '../../models/food_item.dart';
import '../../services/food_service.dart';

class UnrestrictFoodItemPage extends StatefulWidget {
  const UnrestrictFoodItemPage({Key? key}) : super(key: key);

  @override
  State<UnrestrictFoodItemPage> createState() => _UnrestrictFoodItemPageState();
}

class _UnrestrictFoodItemPageState extends State<UnrestrictFoodItemPage> {
  List<FoodItem> restrictedItems = [];
  Set<String> selectedItemIds = {};
  bool loading = true;
  String? errorMessage;

  String? studentId;
  String? parentId;
  String? studentName;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Map<String, dynamic>) {
      studentId = args['studentId'];
      parentId = args['parentId'];
      studentName = args['name'];

      print('🛎️ didChangeDependencies called with args: $args');
      print(
          '👤 studentId: $studentId, parentId: $parentId, studentName: $studentName');

      // Load restricted items only when parentId and studentId are available
      if (parentId != null && studentId != null) {
        _loadRestrictedItems();
      } else {
        setState(() {
          errorMessage = "Missing parent or student ID";
          loading = false;
        });
      }
    }
  }

  Future<void> _loadRestrictedItems() async {
    print(
        '⏳ Loading restricted items for parentId=$parentId, studentId=$studentId');

    setState(() {
      loading = true;
      errorMessage = null;
    });

    try {
      final items =
          await FoodService().fetchRestrictedFoodItems(parentId!, studentId!);
      setState(() {
        restrictedItems = items;
        loading = false;
      });
      print('🔒 Restricted items count: ${restrictedItems.length}');
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to load restricted items: $e';
        loading = false;
      });
      print('❌ Error loading restricted items: $e');
    }
  }

  Future<void> _unrestrictSelectedItems() async {
    if (parentId == null || studentId == null || selectedItemIds.isEmpty)
      return;

    try {
      await FoodService().unrestrictMultipleItems(
        parentId: parentId!,
        studentId: studentId!,
        foodItemIds: selectedItemIds.toList(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Items unrestricted successfully!')),
      );

      setState(() {
        selectedItemIds.clear();
      });

      await _loadRestrictedItems();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to unrestrict items: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    print('🖥️ Building UnrestrictFoodItemPage UI...');
    print('🟢 loading: $loading, errorMessage: $errorMessage');
    print('🔒 Restricted items count: ${restrictedItems.length}');
    print('✅ Selected items count: ${selectedItemIds.length}');

    return Scaffold(
      appBar: AppBar(
        title: const Text('Unrestrict Food Items'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.green, Colors.teal],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(
                  child: Text(errorMessage!,
                      style: const TextStyle(color: Colors.red)),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (studentName != null)
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Text(
                          'Unrestrict items for $studentName',
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    Expanded(
                      child: restrictedItems.isEmpty
                          ? const Center(
                              child: Text('No restricted items found'))
                          : ListView.separated(
                              padding: const EdgeInsets.all(16),
                              itemCount: restrictedItems.length,
                              separatorBuilder: (_, __) => const Divider(),
                              itemBuilder: (context, index) {
                                final item = restrictedItems[index];
                                return ListTile(
                                  leading: const Icon(Icons.fastfood),
                                  title: Text(item.name),
                                  subtitle: Text(
                                      'Points: ${item.points} | Stock: ${item.stock}'),
                                  trailing: Checkbox(
                                    value: selectedItemIds.contains(item.id),
                                    onChanged: (bool? selected) {
                                      setState(() {
                                        if (selected == true) {
                                          selectedItemIds.add(item.id);
                                        } else {
                                          selectedItemIds.remove(item.id);
                                        }
                                      });
                                    },
                                  ),
                                );
                              },
                            ),
                    ),
                  ],
                ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: selectedItemIds.isEmpty ? null : _unrestrictSelectedItems,
          icon: const Icon(Icons.check),
          label: const Text('Unrestrict Selected Items'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            padding: const EdgeInsets.symmetric(vertical: 16),
            textStyle: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
