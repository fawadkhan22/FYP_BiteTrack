import 'package:flutter/material.dart';
import 'package:parent_login/login.dart';
import 'package:parent_login/order_summary_page.dart';
import 'package:parent_login/orders.dart';
import 'package:parent_login/student_checkout_panel.dart';
import 'package:parent_login/student_rfid_login_page.dart';
import 'package:parent_login/studentdashboard.dart';
// import 'login.dart'; // Import login page
import 'signup.dart'; // Import signup page
import 'parent_dashboard.dart'; // Import parent dashboard

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parent App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StudentRFIDLoginPage(), // Login page as the initial route
        '/login': (context) => const Login(), // Login page as the initial route
        '/signup': (context) => const Signup(), // Signup page
        '/dashboard': (context) => const ParentDashboard(), // Parent dashboard
        '/studentDashbord' : (context) => const StudentMenuDashboard(),
       
        '/checkout': (context) => const StudentCheckoutPanel(selectedItems: []), // Add the checkout panel
        '/orderSummary': (context) => const OrderSummaryPage(
              totalPoints: 0,
              purchasedItems: [],
            ), // Add order summary page
        '/orders': (context) =>  Orders()
      }
      
    );
  }
}

