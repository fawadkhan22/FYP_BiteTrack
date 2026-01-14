import 'package:flutter/material.dart';
import 'package:bite_track/startpage.dart';
// import 'package:bite_track/loginpage.dart';
import 'package:bite_track/student_rfid_login_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bite Track',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const StartPage(), // Login page as the initial route
        '/login': (context) => const StudentRFIDLoginPage(),
      }
      
    );
  }
}

