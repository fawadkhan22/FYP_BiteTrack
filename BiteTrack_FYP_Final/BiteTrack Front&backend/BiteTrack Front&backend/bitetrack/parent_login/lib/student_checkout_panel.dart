import 'package:flutter/material.dart';

class MenuItem {
  final String name;
  final int points;

  MenuItem({required this.name, required this.points});
}

class StudentCheckoutPanel extends StatelessWidget {
  final List<MenuItem> selectedItems;

  const StudentCheckoutPanel({super.key, required this.selectedItems});

  @override
  Widget build(BuildContext context) {
    final int totalPoints =
        selectedItems.fold(0, (sum, item) => sum + item.points);

    return Scaffold(
      appBar: AppBar(title: const Text("Checkout")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Selected Items:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Expanded(
              child: ListView.builder(
                itemCount: selectedItems.length,
                itemBuilder: (context, index) {
                  final item = selectedItems[index];
                  return ListTile(
                    title: Text(item.name),
                    trailing: Text("${item.points} Points"),
                  );
                },
              ),
            ),
            const Divider(),
            Text("Total Points: $totalPoints",
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/orderSummary',
                    arguments: {
                      'totalPoints': totalPoints,
                      'purchasedItems': selectedItems,
                    },
                  );
                },
                child: const Text("Confirm Checkout"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

