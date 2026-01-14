class FoodItem {
  final String id;
  final String name;
  final int points;
  final int stock;

  FoodItem(
      {required this.id,
      required this.name,
      required this.points,
      required this.stock});

  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      id: json['_id'],
      name: json['name'],
      points: json['points'],
      stock: json['stock'],
    );
  }
}
