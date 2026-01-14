import 'package:flutter/material.dart';

class ParentDashboard extends StatelessWidget {
  const ParentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Parent Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pop(context); // Navigate back to login
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Welcome Message
            const Text(
              'Welcome, Parent!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 20),

            // Points Balance Card
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: const Icon(Icons.account_balance_wallet,
                    color: Colors.blue),
                title: const Text(
                  'Current Points Balance',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('120 Points'), // Replace with dynamic data
                trailing: ElevatedButton(
                  onPressed: () {
                     Navigator.pushNamed(
            context,
            '/orders',
            
          );
                  },
                  child: const Text('Orders'),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Transaction History Section
            const Text(
              'Transaction History',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  // Replace with dynamic data from backend
                  ListTile(
                    leading: Icon(Icons.fastfood, color: Colors.green),
                    title: Text('Chicken Burger'),
                    subtitle: Text('10 Points - 15/11/2024'),
                    trailing: Text('-10 Points',
                        style: TextStyle(color: Colors.red)),
                  ),
                  ListTile(
                    leading: Icon(Icons.local_cafe, color: Colors.brown),
                    title: Text('Hot Chocolate'),
                    subtitle: Text('8 Points - 14/11/2024'),
                    trailing: Text('-8 Points',
                        style: TextStyle(color: Colors.red)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Settings Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to spending limits page
                  },
                  icon: const Icon(Icons.money),
                  label: const Text('Set Spending Limits'),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // Navigate to food restrictions page
                  },
                  icon: const Icon(Icons.no_food),
                  label: const Text('Food Restrictions'),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // Notifications Section
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: ListView(
                children: const [
                  // Example notifications, replace with dynamic data
                  ListTile(
                    leading:
                        Icon(Icons.notifications, color: Colors.blue),
                    title: Text('Order Placed: Chicken Burger'),
                    subtitle: Text('15/11/2024 - 10 Points deducted'),
                  ),
                  ListTile(
                    leading: Icon(Icons.notifications_active,
                        color: Colors.orange),
                    title: Text('Low Balance Alert'),
                    subtitle: Text('Your balance is below 20 points.'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

