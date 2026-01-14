// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import '../../services/parent_api.dart';

// class ParentDashboard extends StatefulWidget {
//   final String parentName;
//   final String parentId;
//   final String token;

//   const ParentDashboard({
//     super.key,
//     required this.parentName,
//     required this.parentId,
//     required this.token,
//   });

//   @override
//   State<ParentDashboard> createState() => _ParentDashboardState();
// }

// class _ParentDashboardState extends State<ParentDashboard> {
//   List<dynamic> children = [];
//   List<dynamic> lowBalanceStudents = [];
//   bool isLoading = true;
//   bool showAlerts = false;

//   @override
//   void initState() {
//     super.initState();
//     fetchChildren();
//     fetchLowBalanceAlerts();
//   }

//   Future<void> fetchChildren() async {
//     try {
//       final url = Uri.parse(
//           'http://localhost:3000/api/parents/${widget.parentId}/students');
//       final response = await http.get(url);
//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         setState(() {
//           children = data['students'];
//           isLoading = false;
//         });
//       } else {
//         throw Exception('Failed to load students');
//       }
//     } catch (e) {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   Future<void> fetchLowBalanceAlerts() async {
//     try {
//       final students = await ParentApi.getLowBalanceAlerts(widget.parentId);
//       setState(() {
//         lowBalanceStudents = students;
//         showAlerts = students.isNotEmpty;
//       });
//     } catch (e) {
//       // Handle error if needed
//     }
//   }

//   Widget _buildStudentCard(Map<String, dynamic> student) {
//     return Card(
//       elevation: 4,
//       margin: const EdgeInsets.symmetric(vertical: 10),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: ListTile(
//         contentPadding:
//             const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//         leading: CircleAvatar(
//           radius: 24,
//           backgroundColor: Colors.green.shade100,
//           child: const Icon(Icons.person, color: Colors.green),
//         ),
//         title: Text(
//           student['name'],
//           style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//         ),
//         subtitle: Text(
//           '💰 Balance: ${student['balance']} points',
//           style: const TextStyle(fontSize: 15),
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 18),
//         onTap: () {
//           Navigator.pushNamed(
//             context,
//             '/student-detail',
//             arguments: {
//               'studentId': student['_id'],
//               'name': student['name'],
//               'balance': student['balance'],
//               'parentId': widget.parentId,
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildLowBalanceAlert() {
//     return Card(
//       color: Colors.red[50],
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 2,
//       margin: const EdgeInsets.only(bottom: 20),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               '⚠️ Low Balance Alert',
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.red,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 10),
//             ...lowBalanceStudents.map((student) => Padding(
//                   padding: const EdgeInsets.only(bottom: 6),
//                   child: Text(
//                     '🔴 ${student['name']} has only ${student['balance']} points left.',
//                     style: const TextStyle(fontSize: 15),
//                   ),
//                 )),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F9FB),
//       appBar: AppBar(
//         backgroundColor: Colors.green,
//         title: Text('Welcome, ${widget.parentName}'),
//         centerTitle: true,
//         elevation: 2,
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () {
//               Navigator.pushReplacementNamed(context, '/login-selection');
//             },
//           ),
//         ],
//       ),
//       body: isLoading
//           ? const Center(child: CircularProgressIndicator())
//           : Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   if (showAlerts) _buildLowBalanceAlert(),
//                   const Text(
//                     'Your Children',
//                     style: TextStyle(
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Expanded(
//                     child: ListView.builder(
//                       itemCount: children.length,
//                       itemBuilder: (context, index) =>
//                           _buildStudentCard(children[index]),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../services/parent_api.dart';

class ParentDashboard extends StatefulWidget {
  final String parentName;
  final String parentId;
  final String token;

  const ParentDashboard({
    super.key,
    required this.parentName,
    required this.parentId,
    required this.token,
  });

  @override
  State<ParentDashboard> createState() => _ParentDashboardState();
}

class _ParentDashboardState extends State<ParentDashboard> {
  List<dynamic> children = [];
  List<dynamic> lowBalanceStudents = [];
  bool isLoading = true;
  bool showAlerts = false;

  @override
  void initState() {
    super.initState();
    fetchChildren();
    fetchLowBalanceAlerts();
  }

  Future<void> fetchChildren() async {
    try {
      final url = Uri.parse(
          'http://localhost:3000/api/parents/${widget.parentId}/students');
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          children = data['students'];
          isLoading = false;
        });
      } else {
        throw Exception('Failed to load students');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchLowBalanceAlerts() async {
    try {
      final students = await ParentApi.getLowBalanceAlerts(widget.parentId);
      setState(() {
        lowBalanceStudents = students;
        showAlerts = students.isNotEmpty;
      });
    } catch (e) {
      // Handle error if needed
    }
  }

  // Widget _buildStudentCard(Map<String, dynamic> student) {
  //   return Card(
  //     elevation: 4,
  //     margin: const EdgeInsets.symmetric(vertical: 10),
  //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  //     child: ListTile(
  //       contentPadding:
  //           const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
  //       leading: CircleAvatar(
  //         radius: 24,
  //         backgroundColor: Colors.green.shade100,
  //         child: const Icon(Icons.person, color: Colors.green),
  //       ),
  //       title: Text(
  //         student['name'],
  //         style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
  //       ),
  //       subtitle: Text(
  //         '💰 Balance: ${student['balance']} points',
  //         style: const TextStyle(fontSize: 15),
  //       ),
  //       trailing: const Icon(Icons.arrow_forward_ios, size: 18),
  //       onTap: () {
  //         Navigator.pushNamed(
  //           context,
  //           '/student-detail',
  //           arguments: {
  //             'studentId': student['_id'],
  //             'name': student['name'],
  //             'balance': student['balance'],
  //             'parentId': widget.parentId,
  //           },
  //         );
  //       },
  //     ),
  //   );
  // }
  Widget _buildStudentCard(Map<String, dynamic> student) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: Colors.green.shade100,
          child: const Icon(Icons.person, color: Colors.green),
        ),
        title: Text(
          student['name'],
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Row(
            children: [
              Icon(
                Icons.account_balance_wallet_rounded,
                color: Colors.green.shade600,
                size: 18,
              ),
              const SizedBox(width: 6),
              Text(
                '${student['balance']} points',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Colors.green.shade800,
                ),
              ),
            ],
          ),
        ),
        trailing:
            const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        onTap: () {
          Navigator.pushNamed(
            context,
            '/student-detail',
            arguments: {
              'studentId': student['_id'],
              'name': student['name'],
              'balance': student['balance'],
              'parentId': widget.parentId,
            },
          );
        },
      ),
    );
  }

  Widget _buildLowBalanceAlert() {
    return Dismissible(
      key: const Key('low_balance_alert'),
      direction: DismissDirection.horizontal,
      onDismissed: (_) => setState(() => showAlerts = false),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFFEBEE),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.red.shade200),
        ),
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.warning_amber_rounded, color: Colors.red),
                const SizedBox(width: 8),
                const Text(
                  'Low Balance Alert',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => setState(() => showAlerts = false),
                  child: const Icon(Icons.close, color: Colors.red),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: lowBalanceStudents
                  .map(
                    (student) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          // const Icon(Icons.circle, size: 8, color: Colors.red),
                          const SizedBox(width: 6),
                          Text(
                            '${student['name']} has only ${student['balance']} points left.',
                            style: const TextStyle(
                                fontSize: 15, color: Colors.red),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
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
        title: Text('Welcome, ${widget.parentName}'),
        centerTitle: true,
        elevation: 2,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/login-selection');
            },
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showAlerts) _buildLowBalanceAlert(),
                  const Text(
                    'Your Children',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      itemCount: children.length,
                      itemBuilder: (context, index) =>
                          _buildStudentCard(children[index]),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
