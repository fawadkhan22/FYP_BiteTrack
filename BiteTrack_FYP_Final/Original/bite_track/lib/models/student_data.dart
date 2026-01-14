class StudentData {
  final String id;
  final String name;
  final String rfid;
  final String parentId;
  final double balance;

  StudentData({
    required this.id,
    required this.name,
    required this.rfid,
    required this.parentId,
    required this.balance,
  });

  factory StudentData.fromJson(Map<String, dynamic> json) {
    return StudentData(
      id: json['_id'] ?? '',
      name: json['name'] ?? '',
      rfid: json['rfid'] ?? '',
      parentId: json['parentId'] ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
    );
  }
}
