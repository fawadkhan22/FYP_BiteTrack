// import 'dart:convert';

// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../../services/student_service.dart';
// import '../../providers/student_provider.dart';

// class RfidLoginPage extends StatefulWidget {
//   const RfidLoginPage({super.key});

//   @override
//   State<RfidLoginPage> createState() => _RfidLoginPageState();
// }

// class _RfidLoginPageState extends State<RfidLoginPage> {
//   final TextEditingController _rfidController = TextEditingController();
//   bool _loading = false;
//   String _error = '';

//   void _handleLogin() async {
//     final rfidCode = _rfidController.text.trim();
//     if (rfidCode.isEmpty) return;

//     setState(() {
//       _loading = true;
//       _error = '';
//     });

//     final service = StudentService();
//     final result = await service.loginWithRFID(rfidCode);

//     print("FULL result object: ${jsonEncode(result)}");

//     if (result != null && result['student'] != null) {
//       final student = result['student'];
//       print("✅ RFID Login Success: rfid_login Page");
//       print("Student ID: ${student['id']}");
//       print("Name: ${student['name']}");
//       print("Balance: \$${student['balance']}");
//       print("Parent ID: ${student['parentId']}");

//       final provider = Provider.of<StudentProvider>(context, listen: false);

//       provider.setStudentData(
//         id: student['id']?.toString() ?? '',
//         name: student['name']?.toString() ?? '',
//         balance: (student['balance'] ?? 0).toDouble(),
//         parentId: student['parentId']!.toString(), // safely handle null
//       );

//       Navigator.pushReplacementNamed(context, '/dashboard/student');
//     } else {
//       setState(() {
//         _error = 'Invalid RFID code. Try again.';
//       });
//     }

//     setState(() {
//       _loading = false;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     _rfidController.addListener(() {
//       if (_rfidController.text.length >= 6) {
//         _handleLogin();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     _rfidController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Student Login (RFID)"),
//         backgroundColor: Colors.cyan[200],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 "Scan your RFID card",
//                 style: TextStyle(fontSize: 22),
//               ),
//               const SizedBox(height: 30),
//               TextField(
//                 controller: _rfidController,
//                 autofocus: true,
//                 decoration: const InputDecoration(
//                   hintText: 'Enter or scan RFID code',
//                   border: OutlineInputBorder(),
//                 ),
//               ),
//               const SizedBox(height: 20),
//               if (_loading)
//                 const CircularProgressIndicator()
//               else
//                 ElevatedButton(
//                   onPressed: _handleLogin,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.cyan,
//                   ),
//                   child: const Text("Login"),
//                 ),
//               const SizedBox(height: 20),
//               if (_error.isNotEmpty)
//                 Text(_error, style: const TextStyle(color: Colors.red)),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../services/student_service.dart';
import '../../providers/student_provider.dart';

class RfidLoginPage extends StatefulWidget {
  const RfidLoginPage({super.key});

  @override
  State<RfidLoginPage> createState() => _RfidLoginPageState();
}

class _RfidLoginPageState extends State<RfidLoginPage> {
  final TextEditingController _rfidController = TextEditingController();
  bool _loading = false;
  String _error = '';

  void _handleLogin() async {
    final rfidCode = _rfidController.text.trim();
    if (rfidCode.isEmpty) return;

    setState(() {
      _loading = true;
      _error = '';
    });

    final service = StudentService();
    final result = await service.loginWithRFID(rfidCode);

    print("FULL result object: ${jsonEncode(result)}");

    if (result != null && result['student'] != null) {
      final student = result['student'];
      print("✅ RFID Login Success: rfid_login Page");
      print("Student ID: ${student['id']}");
      print("Name: ${student['name']}");
      print("Balance: \$${student['balance']}");
      print("Parent ID: ${student['parentId']}");

      final provider = Provider.of<StudentProvider>(context, listen: false);

      provider.setStudentData(
        id: student['id']?.toString() ?? '',
        name: student['name']?.toString() ?? '',
        balance: (student['balance'] ?? 0).toDouble(),
        parentId: student['parentId']!.toString(),
      );

      Navigator.pushReplacementNamed(context, '/dashboard/student');
    } else {
      setState(() {
        _error = 'Invalid RFID code. Try again.';
      });
    }

    setState(() {
      _loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _rfidController.addListener(() {
      if (_rfidController.text.length >= 6) {
        _handleLogin();
      }
    });
  }

  @override
  void dispose() {
    _rfidController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Student Login (RFID)"),
        backgroundColor: Colors.cyan[400],
        centerTitle: true,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                Icon(
                  Icons.nfc_rounded,
                  size: 100,
                  color: Colors.cyan[700],
                ),
                const SizedBox(height: 30),
                const Text(
                  "Scan Your RFID Card",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "Hold your RFID card near the scanner or enter manually",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 30),
                TextField(
                  controller: _rfidController,
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Enter or scan RFID code',
                    prefixIcon: const Icon(Icons.credit_card),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                _loading
                    ? const CircularProgressIndicator()
                    : SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.cyan[400],
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            "Login",
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                      ),
                const SizedBox(height: 20),
                if (_error.isNotEmpty)
                  Text(
                    _error,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
