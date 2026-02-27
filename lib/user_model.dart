class UserModel {
  final int? id;
  final String name;
  final double weight;
  final double height;
  final String result;

  UserModel({
    this.id,
    required this.name,
    required this.weight,
    required this.height,
    required this.result,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'weight': weight,
      'height': height,
      'result': result,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      weight: map['weight'],
      height: map['height'],
      result: map['result'],
    );
  }
}