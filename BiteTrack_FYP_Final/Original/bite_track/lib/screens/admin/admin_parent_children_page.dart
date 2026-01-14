// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;

// class AdminParentChildrenPage extends StatefulWidget {
//   final String parentId;
//   final String parentName;

//   const AdminParentChildrenPage({
//     super.key,
//     required this.parentId,
//     required this.parentName,
//   });

//   @override
//   State<AdminParentChildrenPage> createState() =>
//       _AdminParentChildrenPageState();
// }

// class _AdminParentChildrenPageState extends State<AdminParentChildrenPage> {
//   List<dynamic> children = [];
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     fetchChildren();
//   }

//   Future<void> fetchChildren() async {
//     try {
//       final url = Uri.parse(
//           'http://localhost:3000/api/parents/${widget.parentId}/students');
//       final response = await http.get(url);

//       if (response.statusCode == 200) {
//         final data = jsonDecode(response.body);
//         setState(() {
//           children = data['students'];
//           isLoading = false;
//         });
//       } else {
//         setState(() => isLoading = false);
//       }
//     } catch (e) {
//       setState(() => isLoading = false);
//     }
//   }

//   Future<void> topUpBalance(String studentId, int amount, int index) async {
//     try {
//       final url = Uri.parse('http://localhost:3000/api/admin/topup/$studentId');
//       final response = await http.post(
//         url,
//         headers: {'Content-Type': 'application/json'},
//         body: jsonEncode({'amount': amount}),
//       );

//       if (response.statusCode == 200) {
//         setState(() {
//           children[index]['balance'] += amount;
//         });

//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Balance topped up by $amount points')),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Top-up failed. Please try again.')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error occurred during top-up')),
//       );
//     }
//   }

//   void showTopUpDialog(String studentId, int currentBalance, int index) {
//     final _amountController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text('Top Up Balance for ${children[index]['name']}'),
//         content: TextField(
//           controller: _amountController,
//           keyboardType: TextInputType.number,
//           decoration: const InputDecoration(
//             labelText: 'Enter amount',
//             hintText: 'e.g. 50',
//           ),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.of(context).pop(),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               final amount = int.tryParse(_amountController.text);
//               if (amount != null && amount > 0) {
//                 Navigator.of(context).pop();
//                 topUpBalance(studentId, amount, index);
//               } else {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Enter a valid amount')),
//                 );
//               }
//             },
//             child: const Text('Top Up'),
//           ),
//         ],
//       ),
//     );
//   }

//   void showAddStudentDialog() {
//     final nameController = TextEditingController();
//     final rfidController = TextEditingController();
//     final balanceController = TextEditingController();

//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Add New Student'),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             TextField(
//               controller: nameController,
//               decoration: const InputDecoration(labelText: 'Student Name'),
//             ),
//             TextField(
//               controller: rfidController,
//               decoration: const InputDecoration(labelText: 'RFID'),
//             ),
//             TextField(
//               controller: balanceController,
//               decoration: const InputDecoration(labelText: 'Initial Balance'),
//               keyboardType: TextInputType.number,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text('Cancel'),
//           ),
//           ElevatedButton(
//             onPressed: () async {
//               final name = nameController.text.trim();
//               final rfid = rfidController.text.trim();
//               final balance = int.tryParse(balanceController.text) ?? 0;

//               if (name.isEmpty || rfid.isEmpty) {
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Name and RFID are required')),
//                 );
//                 return;
//               }

//               final response = await http.post(
//                 Uri.parse('http://localhost:3000/api/students/add'),
//                 headers: {'Content-Type': 'application/json'},
//                 body: jsonEncode({
//                   'name': name,
//                   'rfid': rfid,
//                   'balance': balance,
//                   'parentId': widget.parentId,
//                 }),
//               );

//               if (response.statusCode == 201) {
//                 Navigator.pop(context);
//                 fetchChildren();

//                 ScaffoldMessenger.of(context).showSnackBar(
//                   const SnackBar(content: Text('Student added successfully')),
//                 );
//               } else {
//                 final res = jsonDecode(response.body);
//                 ScaffoldMessenger.of(context).showSnackBar(
//                   SnackBar(content: Text(res['message'] ?? 'Add failed')),
//                 );
//               }
//             },
//             child: const Text('Add'),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('👨‍👧 Children of ${widget.parentName}'),
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : children.isEmpty
//               ? const Center(child: Text('No children found.'))
//               : ListView.builder(
//                   itemCount: children.length,
//                   itemBuilder: (context, index) {
//                     final student = children[index];
//                     return ListTile(
//                       title: Text(student['name']),
//                       subtitle: Text('💰 Balance: ${student['balance']}'),
//                       trailing: ElevatedButton(
//                         onPressed: () {
//                           showTopUpDialog(
//                             student['_id'],
//                             student['balance'],
//                             index,
//                           );
//                         },
//                         child: const Text('Top Up'),
//                       ),
//                     );
//                   },
//                 ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: showAddStudentDialog,
//         child: const Icon(Icons.add),
//         tooltip: 'Add Student',
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class AdminParentChildrenPage extends StatefulWidget {
  final String parentId;
  final String parentName;

  const AdminParentChildrenPage({
    super.key,
    required this.parentId,
    required this.parentName,
  });

  @override
  State<AdminParentChildrenPage> createState() =>
      _AdminParentChildrenPageState();
}

class _AdminParentChildrenPageState extends State<AdminParentChildrenPage> {
  List<dynamic> children = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchChildren();
  }

  Future<void> fetchChildren() async {
    setState(() {
      isLoading = true;
    });
    try {
      final url = Uri.parse(
          'http://localhost:3000/api/parents/${widget.parentId}/students');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        setState(() {
          children = data['students'];
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
        _showErrorSnack('Failed to load children');
      }
    } catch (e) {
      setState(() => isLoading = false);
      _showErrorSnack('Error loading children: $e');
    }
  }

  Future<void> topUpBalance(String studentId, int amount, int index) async {
    try {
      final url = Uri.parse('http://localhost:3000/api/admin/topup/$studentId');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'amount': amount}),
      );

      if (response.statusCode == 200) {
        setState(() {
          children[index]['balance'] += amount;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Balance topped up by $amount points')),
        );
      } else {
        _showErrorSnack('Top-up failed. Please try again.');
      }
    } catch (e) {
      _showErrorSnack('Error occurred during top-up');
    }
  }

  void _showErrorSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.redAccent,
      ),
    );
  }

  void showTopUpDialog(String studentId, int currentBalance, int index) {
    final _amountController = TextEditingController();
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Top Up Balance for ${children[index]['name']}'),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _amountController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter amount',
              hintText: 'e.g. 50',
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              final amount = int.tryParse(value ?? '');
              if (amount == null || amount <= 0) {
                return 'Please enter a valid positive amount';
              }
              return null;
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                final amount = int.parse(_amountController.text);
                Navigator.of(context).pop();
                topUpBalance(studentId, amount, index);
              }
            },
            child: const Text('Top Up'),
          ),
        ],
      ),
    );
  }

  void showAddStudentDialog() {
    final nameController = TextEditingController();
    final rfidController = TextEditingController();
    final balanceController = TextEditingController(text: '0');
    final _formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Student'),
        content: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Student Name',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Name is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: rfidController,
                  decoration: const InputDecoration(
                    labelText: 'RFID',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'RFID is required';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: balanceController,
                  decoration: const InputDecoration(
                    labelText: 'Initial Balance',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final bal = int.tryParse(value ?? '');
                    if (bal == null || bal < 0) {
                      return 'Please enter a valid non-negative balance';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (_formKey.currentState!.validate()) {
                final name = nameController.text.trim();
                final rfid = rfidController.text.trim();
                final balance = int.tryParse(balanceController.text) ?? 0;

                final response = await http.post(
                  Uri.parse('http://localhost:3000/api/students/add'),
                  headers: {'Content-Type': 'application/json'},
                  body: jsonEncode({
                    'name': name,
                    'rfid': rfid,
                    'balance': balance,
                    'parentId': widget.parentId,
                  }),
                );

                if (response.statusCode == 201) {
                  Navigator.pop(context);
                  fetchChildren();

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Student added successfully')),
                  );
                } else {
                  final res = jsonDecode(response.body);
                  _showErrorSnack(res['message'] ?? 'Add failed');
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget _buildChildCard(dynamic student, int index) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        title: Text(
          student['name'],
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              const Icon(Icons.account_balance_wallet_rounded,
                  size: 18, color: Colors.green),
              const SizedBox(width: 6),
              Text(
                'Balance: ${student['balance']}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
        trailing: ElevatedButton.icon(
          icon: const Icon(Icons.add_circle_outline),
          label: const Text('Top Up'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onPressed: () {
            showTopUpDialog(student['_id'], student['balance'], index);
          },
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.child_friendly_outlined,
                size: 80, color: Colors.grey.shade400),
            const SizedBox(height: 20),
            Text(
              'No children found for ${widget.parentName}.',
              style: TextStyle(fontSize: 18, color: Colors.grey.shade600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the "+" button below to add a new student.',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Children of ${widget.parentName}'),
        centerTitle: true,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : children.isEmpty
              ? _buildEmptyState()
              : RefreshIndicator(
                  onRefresh: fetchChildren,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    itemCount: children.length,
                    itemBuilder: (context, index) =>
                        _buildChildCard(children[index], index),
                  ),
                ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: showAddStudentDialog,
        icon: const Icon(Icons.person_add),
        label: const Text('Add Student'),
      ),
    );
  }
}
