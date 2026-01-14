// import 'dart:convert'; // For JSON encoding/decoding
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// class StudentRFIDLoginPage extends StatefulWidget {
//   const StudentRFIDLoginPage({super.key});

//   @override
//   _StudentRFIDLoginPageState createState() => _StudentRFIDLoginPageState();
// }

// class _StudentRFIDLoginPageState extends State<StudentRFIDLoginPage> {
//   final TextEditingController _rfidController = TextEditingController();
//   final String backendURL = 'http://localhost:5000'; // Backend URL

//   void onRFIDScanned(String scannedCode) async {
//     try {
//       final response = await http.get(Uri.parse('$backendURL/login/$scannedCode'));

//       if (response.statusCode == 200) {
//         final data = json.decode(response.body);
//         if (data['success']) {
//           // Navigate to dashboard with selected items
//           Navigator.pushNamed(
//             context,
//             '/studentDashbord',
//             arguments: data['selectedItems'], // Pass the student's selected items
            
//           );
//         } else {
//           _showLoginErrorDialog(data['message']);
//         }
//       } else {
//         _showLoginErrorDialog("Failed to authenticate. Please try again.");
//       }
//     } catch (error) {
//       _showLoginErrorDialog("Error connecting to the server. Please try again.");
//     }
//   }

 


//   void _showLoginErrorDialog(String message) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Login Failed"),
//         content: Text(message),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text("OK"),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("RFID Login")),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.credit_card, size: 100, color: Colors.blue),
//             const SizedBox(height: 20),
//             const Text(
//               "Scan your RFID card to continue",
//               style: TextStyle(fontSize: 18),
//             ),
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20.0),
//               child: TextField(
//                 controller: _rfidController,
//                 decoration: const InputDecoration(
//                   border: OutlineInputBorder(),
//                   labelText: "Enter RFID Code",
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//             ElevatedButton(
//               onPressed: () {
//                 final enteredRFID = _rfidController.text.trim();
//                 if (enteredRFID.isNotEmpty) {
//                   onRFIDScanned(enteredRFID);
//                 } else {
//                   _showLoginErrorDialog("Please enter the RFID code.");
//                 }
//               },
//               child: const Text("Login with RFID"),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pushNamed(context, '/login');
//               },
//               child: const Text("Login as a Parent"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }



import 'dart:convert'; // For JSON encoding/decoding
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

class StudentRFIDLoginPage extends StatefulWidget {
  const StudentRFIDLoginPage({super.key});

  @override
  _StudentRFIDLoginPageState createState() => _StudentRFIDLoginPageState();
}

class _StudentRFIDLoginPageState extends State<StudentRFIDLoginPage> {
  final TextEditingController _rfidController = TextEditingController();
  final String backendURL = 'http://localhost:5000'; // Backend URL

  void onRFIDScanned(String scannedCode) async {
    try {
      final response = await http.get(Uri.parse('$backendURL/login/$scannedCode'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success']) {
          // Navigate to dashboard with selected items
          Navigator.pushNamed(
            context,
            '/studentDashbord',
            arguments: data['selectedItems'], // Pass the student's selected items
          );
        } else {
          _showLoginErrorDialog(data['message']);
        }
      } else {
        _showLoginErrorDialog("Failed to authenticate. Please try again.");
      }
    } catch (error) {
      _showLoginErrorDialog("Error connecting to the server. Please try again.");
    }
  }

  void _showLoginErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Login Failed"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("RFID Login")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.credit_card, size: 100, color: Colors.blue),
            const SizedBox(height: 20),
            const Text(
              "Scan your RFID card to continue",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextField(
                controller: _rfidController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Enter RFID Code",
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                final enteredRFID = _rfidController.text.trim();
                if (enteredRFID.isNotEmpty) {
                  onRFIDScanned(enteredRFID);
                } else {
                  _showLoginErrorDialog("Please enter the RFID code.");
                }
              },
              child: const Text("Login with RFID"),
            ),
            const SizedBox(height: 10), // Spacing between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/login');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green, // Green color for the button
              ),
              child: const Text("Login as a Parent"),
            ),
          ],
        ),
      ),
    );
  }
}
