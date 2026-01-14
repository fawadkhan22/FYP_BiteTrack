import 'package:flutter/foundation.dart';

class StudentProvider with ChangeNotifier {
  String? _id;
  String _name = '';
  double _balance = 0.0;
  String? _parentId;

  // Getters
  String? get id => _id;
  String get name => _name;
  double get balance => _balance;
  String? get parentId => _parentId;

  /// Called after RFID login to populate student data
  void setStudentData({
    required String id,
    required String name,
    required double balance,
    required String parentId,
  }) {
    _id = id;
    _name = name;
    _balance = balance;
    _parentId = parentId;
    notifyListeners();

    debugPrint(
        '✅ StudentProvider updated: id=$id, name=$_name, balance=$_balance, parentID=$_parentId');
  }

  /// Update balance locally after order
  void updateBalance(double newBalance) {
    _balance = newBalance;
    notifyListeners();
  }

  /// Clear data on logout
  void clearStudentData() {
    _id = null;
    _name = '';
    _balance = 0.0;
    _parentId = null;
    notifyListeners();
  }

  void logout() {
    _id = '';
    _name = '';
    _balance = 0.0;
    notifyListeners();
  }
}
