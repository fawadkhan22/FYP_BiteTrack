// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';

// class ReportPage extends StatefulWidget {
//   const ReportPage({super.key});

//   @override
//   State<ReportPage> createState() => _ReportPageState();
// }

// class _ReportPageState extends State<ReportPage> {
//   Map<String, dynamic> summary = {};
//   List<dynamic> topItems = [];
//   List<dynamic> salesOverTime = [];
//   List<dynamic> lowStockItems = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchAllReports();
//   }

//   Future<void> fetchAllReports() async {
//     try {
//       final responses = await Future.wait([
//         http.get(Uri.parse('http://localhost:3000/api/reports/summary')),
//         http.get(Uri.parse('http://localhost:3000/api/reports/top-items')),
//         http.get(Uri.parse(
//             'http://localhost:3000/api/reports/sales-over-time?period=daily')),
//         http.get(Uri.parse('http://localhost:3000/api/reports/low-stock')),
//       ]);

//       if (responses.any((res) => res.statusCode != 200)) {
//         throw Exception('One or more responses failed');
//       }

//       setState(() {
//         summary = json.decode(responses[0].body);
//         topItems = json.decode(responses[1].body);
//         salesOverTime = json.decode(responses[2].body);
//         lowStockItems = json.decode(responses[3].body);
//         isLoading = false;
//       });
//     } catch (e) {
//       print('❌ Error fetching reports: $e');
//       setState(() => isLoading = false);
//     }
//   }

//   Widget buildSummaryCard() {
//     return Card(
//       margin: const EdgeInsets.all(12),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text('📊 Summary',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//             const SizedBox(height: 8),
//             Text('Total Orders: ${summary['totalOrders'] ?? 0}'),
//             Text('Total Points Used: ${summary['totalPoints'] ?? 0}'),
//             Text('Total Items Sold: ${summary['totalItemsSold'] ?? 0}'),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildTopItems() {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text('🥇 Top Selling Items',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//             const SizedBox(height: 8),
//             ...topItems.map((item) {
//               final food = item['foodItem'] ?? {};
//               return Text('${food['name']} - Sold: ${item['totalQuantity']}');
//             }),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildSalesOverTime() {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text('📈 Sales Over Time (Daily)',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//             const SizedBox(height: 8),
//             ...salesOverTime.map((entry) {
//               return Text(
//                   '${entry['_id']}: Orders - ${entry['totalOrders']}, Points - ${entry['totalPoints']}');
//             }),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildLowStockItems() {
//     return Card(
//       margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text('⚠️ Low Stock Items',
//                 style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
//             const SizedBox(height: 8),
//             ...lowStockItems.map(
//                 (item) => Text('${item['name']} - Stock: ${item['stock']}')),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("📋 Reports"),
//         backgroundColor: Colors.indigo,
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : ListView(
//               padding: const EdgeInsets.only(bottom: 16),
//               children: [
//                 buildSummaryCard(),
//                 buildTopItems(),
//                 buildSalesOverTime(),
//                 buildLowStockItems(),
//               ],
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ReportPage extends StatefulWidget {
  const ReportPage({super.key});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  Map<String, dynamic> summary = {};
  List<dynamic> topItems = [];
  List<dynamic> salesOverTime = [];
  List<dynamic> lowStockItems = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAllReports();
  }

  Future<void> fetchAllReports() async {
    try {
      final responses = await Future.wait([
        http.get(Uri.parse('http://localhost:3000/api/reports/summary')),
        http.get(Uri.parse('http://localhost:3000/api/reports/top-items')),
        http.get(Uri.parse(
            'http://localhost:3000/api/reports/sales-over-time?period=daily')),
        http.get(Uri.parse('http://localhost:3000/api/reports/low-stock')),
      ]);

      if (responses.any((res) => res.statusCode != 200)) {
        throw Exception('One or more responses failed');
      }

      setState(() {
        summary = json.decode(responses[0].body);
        topItems = json.decode(responses[1].body);
        salesOverTime = json.decode(responses[2].body);
        lowStockItems = json.decode(responses[3].body);
        isLoading = false;
      });
    } catch (e) {
      print('Error fetching reports: $e');
      setState(() => isLoading = false);
    }
  }

  Widget buildSectionHeader(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
              fontWeight: FontWeight.bold, fontSize: 20, color: color),
        ),
      ],
    );
  }

  Widget buildSummaryCard() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 5,
      shadowColor: Colors.indigo.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionHeader(Icons.bar_chart, 'Summary', Colors.indigo),
            const SizedBox(height: 12),
            Text('Total Orders: ${summary['totalOrders'] ?? 0}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Total Points Used: ${summary['totalPoints'] ?? 0}',
                style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 6),
            Text('Total Items Sold: ${summary['totalItemsSold'] ?? 0}',
                style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget buildTopItems() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 5,
      shadowColor: Colors.amber.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionHeader(
                Icons.emoji_events, 'Top Selling Items', Colors.amber.shade700),
            const SizedBox(height: 12),
            if (topItems.isEmpty)
              const Text("No data available", style: TextStyle(fontSize: 16)),
            ...topItems.map((item) {
              final food = item['foodItem'] ?? {};
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text('${food['name']} - Sold: ${item['totalQuantity']}',
                    style: const TextStyle(fontSize: 16)),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget buildSalesOverTime() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 5,
      shadowColor: Colors.green.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionHeader(Icons.show_chart, 'Sales Over Time (Daily)',
                Colors.green.shade700),
            const SizedBox(height: 12),
            if (salesOverTime.isEmpty)
              const Text("No data available", style: TextStyle(fontSize: 16)),
            ...salesOverTime.map((entry) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                    '${entry['_id']}: Orders - ${entry['totalOrders']}, Points - ${entry['totalPoints']}',
                    style: const TextStyle(fontSize: 16)),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }

  Widget buildLowStockItems() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      elevation: 5,
      shadowColor: Colors.red.shade100,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildSectionHeader(Icons.warning_amber_outlined, 'Low Stock Items',
                Colors.red.shade700),
            const SizedBox(height: 12),
            if (lowStockItems.isEmpty)
              const Text("No items are low in stock",
                  style: TextStyle(fontSize: 16)),
            ...lowStockItems
                .map(
                  (item) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text('${item['name']} - Stock: ${item['stock']}',
                        style: const TextStyle(fontSize: 16)),
                  ),
                )
                .toList(),
          ],
        ),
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
              colors: [Color(0xFF283593), Color(0xFF5C6BC0)], // Indigo gradient
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: AppBar(
            title: const Text("Reports",
                style: TextStyle(fontWeight: FontWeight.w600)),
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
          ),
        ),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: fetchAllReports,
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: [
                  buildSummaryCard(),
                  buildTopItems(),
                  buildSalesOverTime(),
                  buildLowStockItems(),
                ],
              ),
            ),
    );
  }
}
