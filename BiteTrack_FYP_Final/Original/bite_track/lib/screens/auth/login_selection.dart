// import 'package:flutter/material.dart';

// class LoginSelectionPage extends StatelessWidget {
//   const LoginSelectionPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Choose Login Type'),
//         centerTitle: true,
//         backgroundColor: Colors.cyan[200],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(24.0),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             LoginOptionButton(
//               label: 'Login with RFID (Student)',
//               icon: Icons.nfc_rounded,
//               color: Colors.blueAccent,
//               onTap: () {
//                 Navigator.pushNamed(context, '/login/student');
//               },
//             ),
//             const SizedBox(height: 20),
//             LoginOptionButton(
//               label: 'Login as Parent',
//               icon: Icons.person,
//               color: Colors.green,
//               onTap: () {
//                 Navigator.pushNamed(context, '/login/parent');
//               },
//             ),
//             const SizedBox(height: 20),
//             LoginOptionButton(
//               label: 'Login as Admin',
//               icon: Icons.admin_panel_settings,
//               color: Colors.blueGrey,
//               onTap: () {
//                 Navigator.pushNamed(context, '/login/admin');
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class LoginOptionButton extends StatelessWidget {
//   final String label;
//   final IconData icon;
//   final Color color;
//   final VoidCallback onTap;

//   const LoginOptionButton({
//     super.key,
//     required this.label,
//     required this.icon,
//     required this.color,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton.icon(
//       onPressed: onTap,
//       style: ElevatedButton.styleFrom(
//         backgroundColor: color,
//         minimumSize: const Size(double.infinity, 60),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       ),
//       icon: Icon(icon, size: 28, color: Colors.white),
//       label: Text(
//         label,
//         style: const TextStyle(fontSize: 18, color: Colors.white),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class LoginSelectionPage extends StatelessWidget {
  const LoginSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Choose Login Type'),
        centerTitle: true,
        backgroundColor: const Color(0xFFD0EAE7),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🔽 Logo added here
            Column(
              children: [
                Image.asset(
                  'assets/logo.jpeg',
                  height: 120,
                ),
                const SizedBox(height: 40),
              ],
            ),

            LoginOptionButton(
              label: 'Login with RFID (Student)',
              icon: Icons.nfc_rounded,
              color: Colors.blueAccent,
              onTap: () {
                Navigator.pushNamed(context, '/login/student');
              },
            ),
            const SizedBox(height: 20),
            LoginOptionButton(
              label: 'Login as Parent',
              icon: Icons.person,
              color: Colors.green,
              onTap: () {
                Navigator.pushNamed(context, '/login/parent');
              },
            ),
            const SizedBox(height: 20),
            LoginOptionButton(
              label: 'Login as Admin',
              icon: Icons.admin_panel_settings,
              color: Colors.blueGrey,
              onTap: () {
                Navigator.pushNamed(context, '/login/admin');
              },
            ),
          ],
        ),
      ),
    );
  }
}

class LoginOptionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const LoginOptionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: Icon(icon, size: 28, color: Colors.white),
      label: Text(
        label,
        style: const TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}
