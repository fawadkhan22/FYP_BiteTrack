// import 'dart:convert';
// import 'package:flutter/material.dart';
// import '../../services/parent_api.dart';

// class ParentSignupPage extends StatefulWidget {
//   const ParentSignupPage({super.key});

//   @override
//   State<ParentSignupPage> createState() => _ParentSignupPageState();
// }

// class _ParentSignupPageState extends State<ParentSignupPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();

//   bool _loading = false;
//   String _error = '';

//   Future<void> _signup() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() {
//       _loading = true;
//       _error = '';
//     });

//     try {
//       final response = await ParentApi.signup(
//         name: _nameController.text.trim(),
//         email: _emailController.text.trim(),
//         password: _passwordController.text.trim(),
//       );

//       final data = response.body.isNotEmpty ? response.body : '';
//       final decoded = data.isNotEmpty ? jsonDecode(data) : {};

//       if (response.statusCode == 201) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Signup successful! Please login.')),
//         );
//         Navigator.pushReplacementNamed(context, '/login/parent');
//       } else {
//         setState(() {
//           _error = decoded['message'] ?? 'Signup failed';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         _error = 'Error connecting to server';
//       });
//     } finally {
//       setState(() {
//         _loading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Parent Signup"),
//         backgroundColor: Colors.green,
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(24),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               const Text(
//                 "Create Parent Account",
//                 style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//               ),
//               const SizedBox(height: 20),
//               TextFormField(
//                 controller: _nameController,
//                 decoration: const InputDecoration(labelText: "Name"),
//                 validator: (value) =>
//                     value!.isEmpty ? 'Please enter your name' : null,
//               ),
//               TextFormField(
//                 controller: _emailController,
//                 decoration: const InputDecoration(labelText: "Email"),
//                 keyboardType: TextInputType.emailAddress,
//                 validator: (value) =>
//                     value!.isEmpty ? 'Please enter your email' : null,
//               ),
//               TextFormField(
//                 controller: _passwordController,
//                 obscureText: true,
//                 decoration: const InputDecoration(labelText: "Password"),
//                 validator: (value) => value!.length < 6
//                     ? 'Password must be at least 6 characters'
//                     : null,
//               ),
//               const SizedBox(height: 20),
//               if (_loading)
//                 const CircularProgressIndicator()
//               else
//                 ElevatedButton(
//                   onPressed: _signup,
//                   style:
//                       ElevatedButton.styleFrom(backgroundColor: Colors.green),
//                   child: const Text("Sign Up"),
//                 ),
//               const SizedBox(height: 10),
//               TextButton(
//                 onPressed: () {
//                   Navigator.pushReplacementNamed(context, '/login/parent');
//                 },
//                 child: const Text("Already have an account? Login"),
//               ),
//               if (_error.isNotEmpty)
//                 Padding(
//                   padding: const EdgeInsets.only(top: 12),
//                   child: Text(
//                     _error,
//                     style: const TextStyle(color: Colors.red),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import '../../services/parent_api.dart';

class ParentSignupPage extends StatefulWidget {
  const ParentSignupPage({super.key});

  @override
  State<ParentSignupPage> createState() => _ParentSignupPageState();
}

class _ParentSignupPageState extends State<ParentSignupPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _loading = false;
  String _error = '';

  // ✅ Strong password check function
  bool isStrongPassword(String password) {
    final pattern = RegExp(
        r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*#?&^_-])[A-Za-z\d@$!%*#?&^_-]{8,}$');
    return pattern.hasMatch(password);
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _loading = true;
      _error = '';
    });

    try {
      final response = await ParentApi.signup(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      final data = response.body.isNotEmpty ? response.body : '';
      final decoded = data.isNotEmpty ? jsonDecode(data) : {};

      if (response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Signup successful! Please login.')),
        );
        Navigator.pushReplacementNamed(context, '/login/parent');
      } else {
        setState(() {
          _error = decoded['message'] ?? 'Signup failed';
        });
      }
    } catch (e) {
      setState(() {
        _error = 'Error connecting to server';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parent Signup"),
        backgroundColor: Colors.green,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Create Parent Account",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "Name"),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your name' : null,
              ),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: "Email"),
                keyboardType: TextInputType.emailAddress,
                validator: (value) =>
                    value!.isEmpty ? 'Please enter your email' : null,
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: "Password"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  if (!isStrongPassword(value)) {
                    return 'Password must be 8+ chars, include uppercase, lowercase,\nnumber & special character.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              if (_loading)
                const CircularProgressIndicator()
              else
                ElevatedButton(
                  onPressed: _signup,
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  child: const Text("Sign Up"),
                ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/login/parent');
                },
                child: const Text("Already have an account? Login"),
              ),
              if (_error.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(
                    _error,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
