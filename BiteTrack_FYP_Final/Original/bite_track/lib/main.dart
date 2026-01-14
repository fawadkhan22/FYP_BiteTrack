// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'providers/user_provider.dart';
// import 'providers/student_provider.dart';

// import 'screens/welcome/welcome_page.dart';
// import 'screens/auth/login_selection.dart';
// import 'screens/student/rfid_login.dart';
// import 'screens/student/student_dashboard.dart';
// import 'screens/parent/parent_signup.dart';
// import 'screens/parent/parent_login.dart';
// import 'screens/parent/parent_dashboard.dart';
// import 'screens/admin/admin_login.dart';
// import 'screens/admin/admin_dashboard.dart';
// import 'screens/student/cart_page.dart';

// void main() {
//   runApp(
//     MultiProvider(
//       providers: [
//         ChangeNotifierProvider(create: (_) => UserProvider()),
//         ChangeNotifierProvider(create: (_) => StudentProvider()),
//       ],
//       child: const BiteTrackApp(),
//     ),
//   );
// }

// class BiteTrackApp extends StatelessWidget {
//   const BiteTrackApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'BiteTrack',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(primarySwatch: Colors.green),
//       initialRoute: '/welcome',
//       routes: {
//         '/welcome': (context) => const WelcomePage(),
//         '/login-selection': (context) => const LoginSelectionPage(),
//         '/login/student': (context) => const RfidLoginPage(),
//         '/signup/parent': (context) => const ParentSignupPage(),
//         '/login/parent': (context) => const ParentLoginPage(),
//         '/login/admin': (context) => const AdminLoginPage(),
//         '/dashboard/student': (context) => const StudentDashboard(),
//       },
//       onGenerateRoute: (settings) {
//         switch (settings.name) {
//           case '/dashboard/student/cart':
//             final args = settings.arguments as Map<String, dynamic>;
//             return MaterialPageRoute(
//               builder: (context) => CartPage(
//                 cart: args['cart'],
//                 items: args['items'],
//               ),
//             );
//           case '/dashboard/parent':
//             final args = settings.arguments as Map<String, dynamic>;
//             return MaterialPageRoute(
//               builder: (context) => ParentDashboard(
//                 parentId: args['parentId'],
//                 parentName: args['parentName'],
//                 token: args['token'],
//               ),
//             );
//           case '/dashboard/admin':
//             return MaterialPageRoute(
//               builder: (context) => const AdminDashboardPage(),
//             );
//           default:
//             return MaterialPageRoute(
//               builder: (context) => Scaffold(
//                 body: Center(
//                   child: Text('No route defined for ${settings.name}'),
//                 ),
//               ),
//             );
//         }
//       },
//     );
//   }
// }

// *****************************************

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/user_provider.dart';
import 'providers/student_provider.dart';

import 'screens/welcome/welcome_page.dart';
import 'screens/auth/login_selection.dart';
import 'screens/student/rfid_login.dart';
import 'screens/student/student_dashboard.dart';
import 'screens/parent/parent_signup.dart';
import 'screens/parent/student_detail_page.dart';
import 'screens/parent/parent_login.dart';
import 'screens/parent/parent_dashboard.dart';
import 'screens/parent/restrict_food_item.dart';
import 'screens/parent/unrestrict_food_item.dart';
import 'screens/admin/admin_login.dart';
import 'screens/admin/admin_dashboard.dart';
import 'screens/student/cart_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => StudentProvider()),
      ],
      child: const BiteTrackApp(),
    ),
  );
}

class BiteTrackApp extends StatelessWidget {
  const BiteTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BiteTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green),
      initialRoute: '/welcome',
      routes: {
        '/welcome': (context) => const WelcomePage(),
        '/login-selection': (context) => const LoginSelectionPage(),
        '/login/student': (context) => const RfidLoginPage(),
        '/signup/parent': (context) => const ParentSignupPage(),
        '/login/parent': (context) => const ParentLoginPage(),
        '/login/admin': (context) => const AdminLoginPage(),
        '/dashboard/student': (context) => const StudentDashboard(),
        '/student-detail': (context) => const StudentDetailPage(),
        '/restrict-food': (context) => const RestrictFoodItemPage(),
        '/unrestrict-food': (context) => const UnrestrictFoodItemPage(),
      },
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/dashboard/student/cart':
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (context) => CartPage(
                cart: args['cart'],
                items: args['items'],
              ),
            );
          case '/dashboard/parent':
            final args = settings.arguments as Map<String, dynamic>;
            return MaterialPageRoute(
              builder: (context) => ParentDashboard(
                parentId: args['parentId'],
                parentName: args['parentName'],
                token: args['token'],
              ),
            );
          case '/dashboard/admin':
            return MaterialPageRoute(
              builder: (context) => const AdminDashboardPage(),
            );
          default:
            return MaterialPageRoute(
              builder: (context) => Scaffold(
                body: Center(
                  child: Text('No route defined for ${settings.name}'),
                ),
              ),
            );
        }
      },
    );
  }
}
