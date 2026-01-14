import 'package:flutter/material.dart';

class MenuItem {
  final String name;
  final int points;

  MenuItem({required this.name, required this.points});
}

class OrderSummaryPage extends StatelessWidget {
  final int totalPoints;
  final List<MenuItem> purchasedItems;

  const OrderSummaryPage(
      {super.key, required this.totalPoints, required this.purchasedItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Order Summary")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Order Purchased",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: purchasedItems.length,
                itemBuilder: (context, index) {
                  final item = purchasedItems[index];
                  return ListTile(
                    leading: const Icon(Icons.fastfood, color: Colors.orange),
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
                onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
                child: const Text("Return to Menu"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
