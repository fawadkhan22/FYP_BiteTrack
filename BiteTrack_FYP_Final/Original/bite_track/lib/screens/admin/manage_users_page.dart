// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import '../admin/admin_parent_children_page.dart';

// class ManageUsersPage extends StatefulWidget {
//   const ManageUsersPage({super.key});

//   @override
//   State<ManageUsersPage> createState() => _ManageUsersPageState();
// }

// class _ManageUsersPageState extends State<ManageUsersPage> {
//   List<dynamic> parents = [];
//   bool loading = true;
//   String error = '';

//   Future<void> fetchParents() async {
//     setState(() {
//       loading = true;
//       error = '';
//     });

//     try {
//       final response = await http.get(
//         Uri.parse('http://localhost:3000/api/admin/parents'),
//       );

//       if (response.statusCode == 200) {
//         final List<dynamic> data = jsonDecode(response.body);
//         setState(() {
//           parents = data;
//         });
//       } else {
//         setState(() {
//           error = 'Failed to load parents';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         error = 'Error: $e';
//       });
//     } finally {
//       setState(() {
//         loading = false;
//       });
//     }
//   }

//   Future<void> deleteParent(String parentId) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text('Delete Parent'),
//         content: const Text(
//             'Are you sure you want to delete this parent and their children?'),
//         actions: [
//           TextButton(
//               onPressed: () => Navigator.pop(context, false),
//               child: const Text('Cancel')),
//           ElevatedButton(
//               onPressed: () => Navigator.pop(context, true),
//               child: const Text('Delete')),
//         ],
//       ),
//     );

//     if (confirmed != true) return;

//     try {
//       final url =
//           Uri.parse('http://localhost:3000/api/admin/delete-parent/$parentId');
//       final response = await http.delete(url);

//       if (response.statusCode == 200) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(content: Text('Parent deleted successfully')),
//         );
//         fetchParents(); // Refresh list
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Failed to delete parent: ${response.body}')),
//         );
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error deleting parent: $e')),
//       );
//     }
//   }

//   @override
//   void initState() {
//     super.initState();
//     fetchParents();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Manage Users')),
//       body: loading
//           ? const Center(child: CircularProgressIndicator())
//           : error.isNotEmpty
//               ? Center(child: Text(error))
//               : ListView.builder(
//                   itemCount: parents.length,
//                   itemBuilder: (context, index) {
//                     final parent = parents[index];
//                     return ListTile(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => AdminParentChildrenPage(
//                               parentId: parent['_id'],
//                               parentName: parent['name'],
//                             ),
//                           ),
//                         );
//                       },
//                       title: Text(parent['name'] ?? 'No Name'),
//                       subtitle: Text(parent['email'] ?? 'No Email'),
//                       trailing: IconButton(
//                         icon: const Icon(Icons.delete, color: Colors.red),
//                         onPressed: () => deleteParent(parent['_id']),
//                       ),
//                     );
//                   },
//                 ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../admin/admin_parent_children_page.dart';

class ManageUsersPage extends StatefulWidget {
  const ManageUsersPage({super.key});

  @override
  State<ManageUsersPage> createState() => _ManageUsersPageState();
}

class _ManageUsersPageState extends State<ManageUsersPage> {
  List<dynamic> parents = [];
  bool loading = true;
  String error = '';

  Future<void> fetchParents() async {
    setState(() {
      loading = true;
      error = '';
    });

    try {
      final response = await http.get(
        Uri.parse('http://localhost:3000/api/admin/parents'),
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        setState(() {
          parents = data;
        });
      } else {
        setState(() {
          error = 'Failed to load parents (status ${response.statusCode})';
          parents = [];
        });
      }
    } catch (e) {
      setState(() {
        error = 'Error: $e';
        parents = [];
      });
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  Future<void> deleteParent(String parentId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Parent'),
        content: const Text(
            'Are you sure you want to delete this parent and their children?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel')),
          ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Delete')),
        ],
      ),
    );

    if (confirmed != true) return;

    try {
      final url =
          Uri.parse('http://localhost:3000/api/admin/delete-parent/$parentId');
      final response = await http.delete(url);

      if (response.statusCode == 200) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Parent deleted successfully'),
              backgroundColor: Colors.green,
              duration: Duration(seconds: 2),
            ),
          );
        }
        fetchParents(); // Refresh list
      } else {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to delete parent: ${response.body}'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error deleting parent: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    fetchParents();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Users'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: fetchParents,
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : error.isNotEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(
                      error,
                      style: const TextStyle(
                          color: Colors.red,
                          fontSize: 16,
                          fontWeight: FontWeight.w600),
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : parents.isEmpty
                  ? const Center(
                      child: Text(
                        'No parents found.',
                        style: TextStyle(fontSize: 18, color: Colors.grey),
                      ),
                    )
                  : RefreshIndicator(
                      onRefresh: fetchParents,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: parents.length,
                        itemBuilder: (context, index) {
                          final parent = parents[index];
                          final name = parent['name'] ?? 'No Name';
                          final email = parent['email'] ?? 'No Email';

                          // Get initials for avatar
                          String initials = '';
                          final names = name.split(' ');
                          if (names.isNotEmpty) {
                            initials += names[0][0];
                            if (names.length > 1) initials += names[1][0];
                          }

                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            elevation: 3,
                            child: ListTile(
                              contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 16),
                              leading: CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Text(
                                  initials.toUpperCase(),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              title: Text(
                                name,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600, fontSize: 18),
                              ),
                              subtitle: Text(email),
                              trailing: Wrap(
                                spacing: 8,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.arrow_forward_ios),
                                    tooltip: 'View Children',
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              AdminParentChildrenPage(
                                            parentId: parent['_id'],
                                            parentName: name,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.redAccent),
                                    tooltip: 'Delete Parent',
                                    onPressed: () =>
                                        deleteParent(parent['_id']),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
    );
  }
}
